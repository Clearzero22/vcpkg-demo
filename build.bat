@echo off
REM vcpkg 示例项目快速启动脚本

echo ========================================
echo   vcpkg 示例项目
echo ========================================
echo.
echo 项目位置: C:\Users\admin\vcpkg-demo
echo.

REM 设置 vcpkg 工具链路径
set VCPKG_TOOLCHAIN=D:\code_tools\c_plus_plus_tools\vcpkg\vcpkg\scripts\buildsystems\vcpkg.cmake

echo 第一步: 安装依赖...
echo ========================================
vcpkg install
if %errorlevel% neq 0 (
    echo ❌ 依赖安装失败
    pause
    exit /b 1
)
echo ✅ 依赖安装成功
echo.

echo 第二步: 创建构建目录...
echo ========================================
if not exist build mkdir build
cd build
echo ✅ 构建目录已创建
echo.

echo 第三步: 配置项目...
echo ========================================
cmake .. -DCMAKE_TOOLCHAIN_FILE=%VCPKG_TOOLCHAIN% -DVCPKG_TARGET_TRIPLET=x64-windows
if %errorlevel% neq 0 (
    echo ❌ CMake 配置失败
    pause
    exit /b 1
)
echo ✅ CMake 配置成功
echo.

echo 第四步: 构建项目...
echo ========================================
cmake --build . --config Release
if %errorlevel% neq 0 (
    echo ❌ 构建失败
    pause
    exit /b 1
)
echo ✅ 构建成功
echo.

echo 第五步: 运行程序...
echo ========================================
Release\demo.exe
echo.

echo ========================================
echo   完成！
echo ========================================
echo.
echo 可执行文件位置: build\Release\demo.exe
echo.

pause