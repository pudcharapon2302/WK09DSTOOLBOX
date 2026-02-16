# ใช้ Python image (สามารถปรับเวอร์ชัน 3.12 เป็นเวอร์ชันที่ตรงกับ .python-version ของคุณได้)
FROM python:3.12-slim

# คัดลอก uv จาก official image มาใช้งาน
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

# ตั้งค่า Working Directory หลัก
WORKDIR /app

# คัดลอกไฟล์จัดการ dependencies
COPY pyproject.toml uv.lock ./

# ติดตั้ง dependencies ผ่าน uv ลงใน system environment ของ Container โดยตรง
RUN uv pip install --system -r pyproject.toml

# คัดลอกซอร์สโค้ดทั้งหมด
COPY . .

# เปลี่ยน Working Directory ไปยังโฟลเดอร์ที่มีไฟล์ manage.py
WORKDIR /app

# เปิด Port 8000
EXPOSE 9000

# รัน Django Development Server
CMD ["python", "manage.py", "runserver", "0.0.0.0:9000"]