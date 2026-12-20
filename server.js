const express = require('express');
const path = require('path');    
const app = express();
const db = require('./db');

app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

app.get('/api/books/search', async (req, res) => {
    try {
        const searchTerm = (req.query.q || '').trim();
        if (!searchTerm) {
            return res.json([]);
        }

        const sql = `
            SELECT b.*, c.name AS categoryname
            FROM books b
            LEFT JOIN category c ON b.categoryid = c.id
            WHERE b.namebook LIKE ? OR c.name LIKE ?
            ORDER BY b.bookid ASC
        `;
        const [books] = await db.query(sql, [`%${searchTerm}%`, `%${searchTerm}%`]);
        res.json(books);
    } catch (error) {
        console.error('Error searching books:', error);
        res.status(500).json({ error: error.message, code: error.code });
    }
});

app.get('/api/books_new', async (req, res) => {
    try {
        await db.query(
        `UPDATE books
         SET status = 'ว่าง',
             borrowername = NULL,
             \`date\` = NULL,
             enddate = NULL
         WHERE status = 'ถูกยืม'
           AND enddate IS NOT NULL
           AND DATE(enddate) < CURDATE()`
        );

        const sql = `
            SELECT b.*, c.name AS categoryname
            FROM books b
            LEFT JOIN category c ON b.categoryid = c.id
            ORDER BY b.bookid ASC
        `;                              
        const [books] = await db.query(sql);
        res.json(books);
    } catch (error) {
        console.error('Error fetching books:', error);
        res.status(500).json({
            error: error.message,
            code: error.code
        });
    }
});


app.post('/api/books_new/borrow', async (req, res) => {
    try {
        await db.query(
        `UPDATE books
         SET status = 'ว่าง',
             borrowername = NULL,
             \`date\` = NULL,
             enddate = NULL
         WHERE status = 'ถูกยืม'
           AND enddate IS NOT NULL
           AND DATE(enddate) < CURDATE()`
        );

        const { bookid, borrowername, status ,date, enddate } = req.body;
        console.log('ข้อมูลที่ได้รับ:', req.body);

        // เช็กว่าข้อมูลครบไหม
        if (!bookid || !borrowername || !status || !date || !enddate) {
            return res.status(400).json({ message: 'กรอกข้อมูลไม่ครบ' });
        }

        // เช็กซ้ำที่ server อีกที: วันสิ้นสุดต้องไม่ก่อนวันเริ่ม และไม่เกิน 7 วัน
        const days = (new Date(enddate) - new Date(date)) / (1000 * 60 * 60 * 24);
        if (days < 0 || days > 7) {
            return res.status(400).json({ message: 'ระยะเวลายืมต้องไม่เกิน 7 วัน' });
        }

        // ขั้นที่ 1: หาหนังสือเล่มนี้ในตาราง books ก่อน
        const [rows] = await db.query('SELECT status FROM books WHERE bookid = ?', [bookid]);

        if (rows.length === 0) {
            return res.status(404).json({ message: `ไม่พบรหัส ${bookid} ในตาราง books` });
        }

        // เจอแล้ว แต่ถูกยืมไปแล้ว
        if (rows[0].status === status) {
            return res.status(409).json({ message: 'หนังสือเล่มนี้ถูกยืมไปแล้ว' });
        }

        // ขั้นที่ 2: บันทึกชื่อผู้ยืม + วันเริ่ม (คอลัมน์ date) + วันสิ้นสุด (คอลัมน์ enddate) และเปลี่ยนสถานะ
        await db.query(
            'UPDATE books SET borrowername = ?, `date` = ?, enddate = ?, status = ? WHERE bookid = ?',
            [borrowername, date, enddate, status, bookid]
        );

        res.json({ message: 'บันทึกการยืมเรียบร้อย' });
      } catch (error) {
        console.error('Error saving borrow:', error);
        res.status(500).json({ message: 'เกิดข้อผิดพลาดที่เซิร์ฟเวอร์' });
    }
});

app.listen(3000, () => {console.log('Server is running on http://localhost:3000');});