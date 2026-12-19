# Hướng dẫn tạo & flash file `.zip` BakaSU + SUSFS cho Mi Mix 4 (`odin`) — crDroid 13 (Android 17)

Bộ công cụ này đã được **khớp sẵn 100%** với file ROM `crDroidAndroid-17.0-20261026-gapps-odin-v13.0.zip`:
- **Kernel gốc của ROM:** `5.4.302-inkypen-v2+` (nhánh `Inkypen79/kernel_xiaomi_odin` — `lineage-24.0`)
- **Compiler gốc của ROM:** Android Clang `r574158` (LLVM 21.0.0)
- **Root:** `Baka-SU/BakaSU` tag `v4.2.0-rc3` (nhánh kế tiếp của ReSukiSU)
- **SUSFS:** `v2.1.0` (đã test áp 4 patch lên `lineage-24.0` → **0 lỗi, 0 conflict**)
- **Giữ nguyên `CONFIG_LOCALVERSION="-inkypen-v2"`** để tương thích module Wi-Fi/UWB (`/vendor/lib/modules`) của ROM
- **Đóng gói AnyKernel3** cho `odin` (A/B, boot header v3, chỉ thay nhân `Image`, không động `ramdisk` hay `vendor_boot`)

---

## Cách lấy file `.zip` (chỉ mất ~5 phút thao tác + ~15–20 phút máy chủ GitHub tự build)

1. Đăng nhập **GitHub** (tạo tài khoản miễn phí nếu chưa có).
2. Bấm **New repository** → đặt tên ví dụ `odin-bakasu-susfs` → để **Public** → bấm **Create repository**.
3. Tải **toàn bộ các file và thư mục** trong `odin-bakasu-susfs` lên repo đó (bao gồm cả thư mục ẩn `.github/workflows/build-odin-bakasu.yml`).
   - *Mẹo dễ nhất trên Mac:* mở Terminal chạy 4 dòng sau (thay `TEN_GITHUB` bằng tên tài khoản GitHub của bạn):
     ```bash
     cd /Users/admin/.gemini/antigravity/scratch/odin-bakasu-susfs
     git init -b main
     git add .
     git commit -m "init odin bakasu susfs builder"
     git remote add origin https://github.com/TEN_GITHUB/odin-bakasu-susfs.git
     git push -u origin main
     ```
4. Sau khi push xong, vào tab **Actions** trên GitHub → chọn workflow **`Build Odin 5.4.302 BakaSU + SUSFS (crDroid 13 / A17)`** (nếu chưa tự chạy thì bấm **Run workflow**).
5. Đợi ~15–25 phút cho hiện dấu tích xanh ✅ → kéo xuống mục **Artifacts** → tải **`Odin-5.4.302-BakaSU-SUSFS-crDroid13`**, giải nén ra sẽ có:
   - **`Odin-5.4.302-BakaSU-SUSFS-crDroid13.zip`** (file flash qua OrangeFox R12)
   - **`BakaSU-ReSukiSU-v4.2.0-rc3-arm64-v8a.apk`** (app quản lý root)

---

## Cách flash bằng OrangeFox R12 (an toàn)

1. Chép `Odin-5.4.302-BakaSU-SUSFS-crDroid13.zip` và file `.apk` vào máy.
2. Khởi động vào **OrangeFox R12**.
3. **BẮT BUỘC BACKUP TRƯỚC:** vào mục **Backup** → tích chọn **Boot** → vuốt để backup (nếu lỡ lỗi thì restore lại `Boot` là máy lên lại ngay).
4. Vào **Files** → chọn **`Odin-5.4.302-BakaSU-SUSFS-crDroid13.zip`** → vuốt để flash.
5. **Reboot System**.
6. Vào Android → cài file **`BakaSU-ReSukiSU-v4.2.0-rc3-arm64-v8a.apk`** → mở lên kiểm tra trạng thái **Working** và **SUSFS v2.1.0**.

> **Lưu ý:** Sau khi máy lên bình thường, muốn tinh chỉnh ẩn đường dẫn (`sus_path`) và kéo 3 tick Play Integrity thì cài thêm các module trong app quản lý: `susfs4ksu` (bản userspace WebUI), `ReZygisk`, `PlayIntegrityFork`, `TrickyStore` (kèm `keybox.xml` còn sống) và `HMA` (Hide My Applist).
