# ImageGlass 便携版文件关联脚本

用于将 **ImageGlass 便携版**关联为 Windows 图片文件的默认打开程序，并可在需要时恢复原有文件关联。

## 文件说明

- `set_imageglass_associations.bat`：设置 ImageGlass 文件关联。
- `rollback_imageglass_associations.bat`：恢复设置前的文件关联并移除相关注册信息。

## 使用方法

1. 将脚本与 `ImageGlass.exe`、`imageglass_userchoice.ps1` 和 `SFTA.ps1` 放在同一目录。
2. 双击运行 `set_imageglass_associations.bat`。
3. 根据提示选择：
   - `1`：关联常用图片格式（16 种）。
   - `2`：关联 ImageGlass 支持的全部图片格式。

如需撤销设置，双击运行 `rollback_imageglass_associations.bat`。

## 命令行参数

```bat
set_imageglass_associations.bat --common       rem 关联常用格式
set_imageglass_associations.bat --all          rem 关联全部格式
set_imageglass_associations.bat --dry-run      rem 预览常用格式，不修改注册表
set_imageglass_associations.bat --dry-run-all  rem 预览全部格式，不修改注册表
set_imageglass_associations.bat --verify       rem 检查当前关联状态
```

## 注意事项

- 文件关联仅针对当前 Windows 用户。
- 请勿在设置关联后随意移动或重命名 ImageGlass 所在目录；如需移动，建议先执行回滚，移动后再重新设置。
- 脚本运行期间请勿删除其依赖文件。
