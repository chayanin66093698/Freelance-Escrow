# DigitalWork Solutions
## Freelance Escrow & Smart Payment Platform

ระบบจ้างงานฟรีแลนซ์และชำระเงินตามผลงานด้วย Smart Contract บน Ethereum Sepolia Testnet สำหรับวิชา CSI301

## Project Overview
ระบบทำหน้าที่เป็นตัวกลางเก็บเงินค่าจ้าง (Escrow) เพื่อช่วยลดความเสี่ยงจากการไม่ชำระเงินและการไม่ส่งมอบงาน โดยจะจ่ายเงินเมื่อผู้ว่าจ้างอนุมัติผลงาน หรือเมื่อผู้ดูแลตัดสินข้อพิพาท

## Features
| Function | Description |
|---|---|
| Create Contract | สร้างข้อตกลง ระบุชื่อโครงการ รายละเอียด ค่าจ้าง กำหนดส่ง และที่อยู่ฟรีแลนซ์ |
| Deposit Payment | ฝาก ETH เป็นหลักประกัน |
| Submit Work | ส่งหลักฐานผลงานผ่าน URL หรือ Hash |
| Approve & Release Payment | อนุมัติผลงานและจ่ายเงิน |
| Dispute Management | เปิดข้อพิพาทและตัดสินคืนเงินหรือจ่ายเงิน |
| Transaction Tracking | ตรวจสอบสถานะและประวัติธุรกรรม |

## Technologies
- Solidity 0.8.26
- Remix IDE
- Ethereum Sepolia Testnet
- MetaMask
- HTML, CSS, JavaScript และ ethers.js
- GitHub Pages

## Project Links
- Website (GitHub Pages): https://chayanin66093698.github.io/Freelance-Escrow/
- Repository: https://github.com/chayanin66093698/Freelance-Escrow
- Blockchain Explorer: https://sepolia.etherscan.io/
- Smart Contract Address: `ระบุ Contract Address ที่ Deploy จาก Remix`

## How to Use
1. เปิดเว็บไซต์และเชื่อมต่อ MetaMask
2. เลือกเครือข่าย Sepolia Testnet
3. กรอก Contract Address และโหลดข้อมูล
4. สร้างข้อตกลงจ้างงาน โดยระบุ Wallet Address ของฟรีแลนซ์
5. ฝากเงินค่าจ้างเข้าสู่ Smart Contract
6. ส่งหลักฐานผลงาน
7. อนุมัติผลงานเพื่อจ่ายเงิน หรือเปิดข้อพิพาทให้ผู้ดูแลตัดสิน
8. ตรวจสอบสถานะและ Transaction Hash

## Contract Status
| Value | Status | Meaning |
|---|---|---|
| 0 | Created | สร้างข้อตกลงแล้ว |
| 1 | Funded | ฝากเงินแล้ว |
| 2 | Submitted | ส่งผลงานแล้ว |
| 3 | Completed | จ่ายเงินสำเร็จ |
| 4 | Disputed | อยู่ระหว่างข้อพิพาท |
| 5 | Refunded | คืนเงินแล้ว |

## Business Rules
- ไม่สามารถจ่ายเงินซ้ำได้
- ไม่สามารถเบิกเงินก่อนเข้าเงื่อนไขอนุมัติหรือระงับข้อพิพาท
- เฉพาะผู้มีสิทธิ์ตามบทบาทเท่านั้นที่เรียกฟังก์ชันที่เกี่ยวข้องได้

## Testing Notes
โปรเจกต์นี้ใช้ SepoliaETH สำหรับทดสอบเท่านั้น สามารถใช้ MetaMask บัญชีเดียวจำลองบทบาทผู้ว่าจ้าง ฟรีแลนซ์ และผู้ดูแลระบบได้ สำหรับการใช้งานจริงควรแยกบัญชีแต่ละบทบาท และตรวจสอบความปลอดภัยของ Smart Contract ก่อนใช้งาน

## Developer
- ชญานิน อ่างอินทร์
- Student ID: 66093698
- Computer Science
