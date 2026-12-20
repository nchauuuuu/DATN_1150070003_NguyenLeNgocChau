@echo off
setlocal
cd /d "%~dp0"
if not exist "AERIS.exe" (
  echo Khong tim thay AERIS.exe. Vui long GIAI NEN TOAN BO file ZIP vao thu muc rieng.
  pause
  exit /b 1
)
echo =============================================
echo AERIS HCMC - C7 - DO AN TOT NGHIEP 2026
echo =============================================
echo Dang khoi dong AERIS...
echo Trinh duyet se mo tu dong; khong dong cua so nay khi dang su dung.
echo Neu trinh duyet khong mo, xem dia chi Website duoc in ben duoi.
echo.
"%~dp0AERIS.exe"
if errorlevel 1 (
  echo.
  echo Khong khoi dong duoc AERIS. Gui anh man hinh loi de kiem tra.
)
echo.
echo AERIS da ket thuc. Nhan phim bat ky de dong.
pause >nul
