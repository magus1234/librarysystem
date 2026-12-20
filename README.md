Library System (ระบบยืม-คืนหนังสือ)

เว็บแอปพลิเคชันสำหรับจัดการข้อมูลหนังสือ การยืม และการคืนหนังสือ พัฒนาด้วย Node.js, Express และฐานข้อมูล MySQL

ฟีเจอร์หลัก
แสดงรายการหนังสือ: ดูข้อมูลหนังสือทั้งหมด พร้อมรูปภาพปกและรายละเอียดหมวดหมู่
ค้นหาและแยกหมวดหมู่: ค้นหารายชื่อหนังสือและกรองข้อมูลตามหมวดหมู่ได้
ระบบยืม-คืนหนังสือ: บันทึกข้อมูลการยืม-คืนหนังสือ และอัปเดตสถานะของหนังสือ

อุปกรณ์ที่ใช้
Frontend: HTML5, CSS3, JavaScript
Backend: Node.js, Express.js
Database: MySQL (ใช้งานผ่าน XAMPP)


วิธีการติดตั้งและรันโปรเจกต์ (Installation & Run)

1. ดาวน์โหลดโปรเจกต์ (Clone Repository)
    ```bash
   git clone https://github.com
   cd librarysystem
   ```

2. ติดตั้ง Library ที่จำเป็น
   ```bash
   npm install
   ```

3. ตั้งค่าฐานข้อมูล (Database Setup)
     เปิดโปรแกรม XAMPP แล้วกด Start ที่ Apache และ MySQL
     เข้าไปที่ `http://localhost/phpmyadmin` และสร้างฐานข้อมูลใหม่
     กด Import ไฟล์ `books_new.sql` ที่อยู่ในโฟลเดอร์โปรเจกต์
     ตรวจสอบการตั้งค่าการเชื่อมต่อฐานข้อมูล (เช่น ชื่อฐานข้อมูล, User, Password) ในไฟล์ `db.js` ให้ตรงกับเครื่อง

4. Runserver
   ```bash
   node server.js
   ```

5. เข้าใช้งานผ่านเบราว์เซอร์
   เปิดเบราว์เซอร์แล้วเข้าไปที่: `http://localhost:3000`
