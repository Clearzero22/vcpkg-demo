# vcpkg Windows 快速开始指南

## 🎯 你现在拥有的资源

### 1. 私有 vcpkg 仓库
**位置**: `C:\Users\admin\my-vcpkg-registry`

包含:
- ✅ 示例包 `example-package`
- ✅ 配置文件和脚本
- ✅ 完整文档

### 2. 示例项目
**位置**: `C:\Users\admin\vcpkg-demo`

包含:
- ✅ CMake 配置
- ✅ C++ 示例代码
- ✅ 一键构建脚本

---

## 🚀 快速开始（3步完成）

### 步骤 1: 打开项目目录

```cmd
cd C:\Users\admin\vcpkg-demo
```

### 步骤 2: 运行构建脚本

```cmd
build.bat
```

这个脚本会自动:
1. 安装依赖包 (fmt)
2. 配置 CMake
3. 构建项目
4. 运行程序

### 步骤 3: 查看结果

程序输出:
```
Hello from vcpkg version 1!
This is a demo project using vcpkg
Numbers: 10 + 20 = 30
Formatting: 3.14
```

---

## 📦 使用私有仓库的包

### 搜索私有包

```cmd
vcpkg search example-package
```

输出:
```
example-package          1.0.0            A custom example package for demonstration
example-package[feature1]                 Enable optional feature 1
example-package[feature2]                 Enable optional feature 2
```

### 安装私有包

```cmd
vcpkg install example-package:x64-windows
```

### 在项目中使用

在 `vcpkg.json` 中添加:

```json
{
  "dependencies": [
    "fmt",
    "example-package"
  ]
}
```

在 `CMakeLists.txt` 中:

```cmake
find_package(example-package CONFIG REQUIRED)
target_link_libraries(demo PRIVATE example-package::example-package)
```

---

## 🔧 手动构建（可选）

如果你想手动控制构建过程:

```cmd
cd C:\Users\admin\vcpkg-demo

# 1. 安装依赖
vcpkg install

# 2. 创建构建目录
mkdir build
cd build

# 3. 配置 CMake
cmake .. ^
    -DCMAKE_TOOLCHAIN_FILE=D:\code_tools\c_plus_plus_tools\vcpkg\vcpkg\scripts\buildsystems\vcpkg.cmake ^
    -DVCPKG_TARGET_TRIPLET=x64-windows

# 4. 构建
cmake --build . --config Release

# 5. 运行
Release\demo.exe
```

---

## 🎯 创建你自己的包

### 快速创建包模板

```cmd
# 从 GitHub 仓库创建
vcpkg create my-library https://github.com/username/my-library

# 编辑包定义
vcpkg edit my-library
```

### 手动创建

```cmd
# 创建包目录
mkdir C:\Users\admin\my-vcpkg-registry\ports\my-library

# 创建必要文件
cd C:\Users\admin\my-vcpkg-registry\ports\my-library
```

需要创建:
1. `vcpkg.json` - 包元数据
2. `portfile.cmake` - 构建脚本
3. `usage` - 使用说明

详细模板和示例请查看:
- `C:\Users\admin\my-vcpkg-registry\README.md`
- `C:\Users\admin\my-vcpkg-registry\WINDOWS-GUIDE.md`

---

## 📚 完整文档位置

| 文档 | 路径 |
|------|------|
| 私有仓库主文档 | `C:\Users\admin\my-vcpkg-registry\README.md` |
| Windows 专用指南 | `C:\Users\admin\my-vcpkg-registry\WINDOWS-GUIDE.md` |
| 配置文件示例 | `C:\Users\admin\my-vcpkg-registry\vcpkg-configuration.json` |
| Windows 配置脚本 | `C:\Users\admin\my-vcpkg-registry\setup-windows.bat` |

---

## 🔍 常用命令速查

### 包管理
```cmd
vcpkg search <包名>           # 搜索包
vcpkg install <包名>:x64-windows    # 安装包
vcpkg list                    # 列出已安装包
vcpkg remove <包名>           # 卸载包
vcpkg update                  # 查看可更新包
vcpkg upgrade                 # 更新所有包
```

### 项目操作
```cmd
vcpkg install                 # 根据当前目录的 vcpkg.json 安装依赖
vcpkg export <包名> --output-dir=dir    # 导出包
vcpkg depend-info <包名>      # 查看依赖关系
```

### 工具
```cmd
vcpkg hash <文件> SHA512      # 计算文件哈希
vcpkg integrate install       # 集成到开发环境
```

---

## 🆘 常见问题

### Q1: 找不到 vcpkg 命令

**解决方案**: 将 vcpkg 添加到 PATH
```cmd
set PATH=%PATH%;D:\code_tools\c_plus_plus_tools\vcpkg\vcpkg
```

### Q2: CMake 找不到 vcpkg 包

**解决方案**: 确保使用工具链文件
```cmd
cmake .. -DCMAKE_TOOLCHAIN_FILE=D:\code_tools\c_plus_plus_tools\vcpkg\vcpkg\scripts\buildsystems\vcpkg.cmake
```

### Q3: 搜索不到私有包

**解决方案**: 检查 `vcpkg-configuration.json` 是否在项目目录中

### Q4: 构建失败

**解决方案**:
1. 确保已安装 Visual Studio 或 C++ 构建工具
2. 运行 `vcpkg integrate install`
3. 检查 CMake 版本（需要 3.15+）

---

## 🎉 现在就开始吧！

打开命令提示符，运行:

```cmd
cd C:\Users\admin\vcpkg-demo
build.bat
```

就这么简单！🚀

---

需要帮助？查看文档或随时问我！