# 我的 Neovim 插件与快捷键

2026-12-19 核对 · Neovim 0.10.4 · 配置入口 `~/.config/nvim/init.vim`

当前由 **vim-plug 管理 36 个插件**，另有 **8 个 CoC 扩展**。下表的仓库名可直接打开源码。按键以本机配置为准，未单独绑定快捷键的插件列出命令或自动生效的条件。

**按键读法**　默认从普通模式开始。Leader 是分号 `;`，所以 `;gg` 是依次按分号、g、g。大写字母需要 Shift，`Ctrl+P` 表示同时按键。以 `:` 开头的命令输入后按回车。

## 常用操作速查

| 想做什么 | 操作 |
| --- | --- |
| 找文件、找当前文件中的行、在项目里找光标下的词 | `Ctrl+P`、`Ctrl+F`、`;ah` |
| 打开目录树、Ranger、当前文件的符号列表 | `;e`、`;r`、`;;` |
| 看定义、声明、引用、文档 | `gd`、`gD`、`gr`、`D` |
| 查看诊断、跳到下一处、尝试修复 | `;cd`、`;ln`、`;lf` |
| 重命名符号、格式化、格式化并保存 | `;lR`、`;l=`、`;=` |
| 注释一行或一段 | 普通模式按 `Backspace`，或用 `V` 选中多行后按 `Backspace` |
| 打开 Git 面板、浮动终端、放大或还原分屏 | `;gg`、`F1`、`;z` |
| 打开配置、查看按键提示 | `;.` 打开 `init.vim`，`:WhichKey` 查看提示 |

## 插件管理

管理器 [junegunn/vim-plug](https://github.com/junegunn/vim-plug) 单独存放在 `~/.config/nvim/autoload/plug.vim`，不计入 36 个插件。安装目录是 `~/.config/nvim/autoload/plugged/`。

- `:PlugStatus` 检查安装状态，`:PlugInstall` 安装缺失项。配置也会在启动时检查缺失的插件目录。
- `:PlugUpdate 插件名` 更新指定插件，例如 `:PlugUpdate fzf.vim`。更新后用 `:PlugDiff` 看变化。
- `:CocList extensions` 查看 CoC 扩展，`:CocList services` 查看语言服务。两类插件分开管理。

## 01–07　启动、目录与搜索

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 01 | **vim-startify** · [mhinz/vim-startify](https://github.com/mhinz/vim-startify) | 启动页展示最近文件、当前目录、会话和书签 | `:Startify` 打开首页，按条目前的编号打开文件，书签 `i` 打开 `init.vim`。用 `:SSave work` 保存会话，`:SLoad work` 恢复。 |
| 02 | **which-key.nvim** · [folke/which-key.nvim](https://github.com/folke/which-key.nvim) | 显示组合键提示，并注册本机多数 Leader 映射 | 用 `:WhichKey` 查看提示。可先按 `;l` 或 `;c` 后稍停，查看代码导航或 CoC 分组。旧配置警告见文末。 |
| 03 | **nerdtree** · [preservim/nerdtree](https://github.com/preservim/nerdtree) | 用侧边目录树浏览文件 | `;e` 开关，`:NERDTreeFind` 定位当前文件。树内 `o` 打开或展开，`i` 横分屏，`s` 竖分屏，`t` 新标签页，`I` 切换隐藏文件。 |
| 04 | **rnvimr** · [kevinhwang91/rnvimr](https://github.com/kevinhwang91/rnvimr) | 在浮窗中使用 Ranger 文件管理器 | `;r` 开关。Ranger 内 `Ctrl+O` 在当前窗口打开，`Ctrl+H` 横分屏，`Ctrl+V` 竖分屏，`Ctrl+T` 新标签页。 |
| 05 | **fzf** · [junegunn/fzf](https://github.com/junegunn/fzf) | 提供模糊匹配程序和 Vim 接口 | `:FZF` 打开文件选择器，输入文件名片段，回车打开，Esc 取消。本机使用插件自带的 `bin/fzf`。 |
| 06 | **fzf.vim** · [junegunn/fzf.vim](https://github.com/junegunn/fzf.vim) | 把文件、行、缓冲区和全文搜索接入 fzf | `Ctrl+P` 执行 `:Files`，`Ctrl+F` 执行 `:BLines`，`:Buffers` 切换缓冲区。`;ah` 用 `:Ag` 搜光标下的词，也可手输 `:Ag TODO`。 |
| 07 | **telescope.nvim** · [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | 用带预览的选择器查找文件、文本和帮助 | `:Telescope find_files` 找文件，`:Telescope live_grep` 边输入边搜索内容，`:Telescope help_tags` 查帮助。全文搜索需要 `rg`。 |

**搜索示例**　在项目根目录按 `Ctrl+P`，输入文件名片段，按 `Ctrl+V` 在竖分屏打开。移到函数名上，按 `gr` 查语言服务识别的引用，或按 `;ah` 查当前工作目录中的文本匹配。可用 `:pwd` 确认搜索起点。

## 08–14　代码导航、语法与调试

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 08 | **coc.nvim** · [neoclide/coc.nvim](https://github.com/neoclide/coc.nvim) | 通过扩展提供补全、跳转、诊断、重命名和格式化 | 使用 `release` 分支。补全菜单出现时用 `Tab`、`Shift+Tab` 前后选择，回车确认。`gd` 跳定义，`Ctrl+O` 返回。更多映射见下表。 |
| 09 | **tagbar** · [preservim/tagbar](https://github.com/preservim/tagbar) | 通过 Ctags 列出当前文件的类、函数等符号 | `;;` 或 `:TagbarToggle` 开关侧栏。回车跳转，`S` 查看符号原型。本机有 Universal Ctags。 |
| 10 | **nvim-treesitter** · [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | 解析语法树，提供结构化高亮 | 打开 C++、Python、YAML 文件自动高亮，这三种解析器已安装。用 `:TSInstallInfo` 查安装情况，`:TSModuleInfo` 查模块。 |
| 11 | **nvim-treesitter-textobjects** · [nvim-treesitter/nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | 把函数和类作为可选择、复制或修改的文本对象 | 在 C++ 或 Python 中，`vaf` 选整个函数，`vif` 选函数体，`vac`、`vic` 选整个类或类内部。`yaf` 复制整个函数。已开启向前查找。 |
| 12 | **playground** · [nvim-treesitter/playground](https://github.com/nvim-treesitter/playground) | 查看语法树、节点和高亮规则 | `:TSPlaygroundToggle` 开关树视图，树内回车跳到节点，`o` 打开查询编辑器，`?` 查看帮助。本机也可用内置的 `:InspectTree` 和 `:Inspect`。 |
| 13 | **vimspector** · [puremourning/vimspector](https://github.com/puremourning/vimspector) | 通过调试适配器设置断点、单步执行、查看变量 | 先准备对应语言的调试适配器和项目启动配置，常用文件为 `.vimspector.json`。按 `F8` 设置断点，`F5` 启动或继续，`:VimspectorBreakpoints` 查看断点。 |
| 14 | **jsonc.vim** · [neoclide/jsonc.vim](https://github.com/neoclide/jsonc.vim) | 为带注释的 JSON 提供语法高亮 | 本机 `ftdetect/json.vim` 将所有 `*.json` 设为 `jsonc`。用 `:set filetype?` 确认。编辑器能显示注释，读取文件的程序仍可能要求严格 JSON。 |

### CoC 快捷键

| 操作 | 按键 |
| --- | --- |
| 定义、声明、引用 | `gd` / `;ld`、`gD` / `;lD`、`gr` / `;lr` |
| 查看光标下的文档 | `D`。在 Vim 脚本和帮助文件中改为查 Vim 帮助 |
| 下一条、上一条诊断 | `;ln`、`;lp`。只看错误用 `;lN`、`;lP` |
| 修复当前问题、重命名符号 | `;lf`、`;lR` |
| 格式化当前文件、格式化并写盘 | `;l=`、`;=`。后者执行自定义命令 `:FormatAndSave`。普通 `:w` 未配置 CoC 自动格式化 |
| 列出诊断、文档大纲、可用命令 | `;cd`、`;co`、`;cc` |
| 打开全局配置、项目配置、重启 CoC | `;c.`、`;c,`、`;cR` |

### 8 个 CoC 扩展

版本取自 `~/.config/coc/extensions/node_modules/` 各包的 `package.json`。在 C++ 样例中，CoC 识别了全部 8 项，激活了 `coc-clangd` 和 `coc-snippets`，clangd 服务成功启动。其余扩展按文件类型或命令激活。

| 扩展与来源 | 本机版本 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| **coc-clangd** · [clangd/coc-clangd](https://github.com/clangd/coc-clangd) | 0.32.0 | C/C++ 补全、诊断和符号索引 | 打开 `.cpp` 后用 `gd`、`gr` 导航。`:CocCommand clangd.switchSourceHeader` 切换头文件和源文件。配置指定 clangd 19.1.2。 |
| **coc-pyright** · [fannheyward/coc-pyright](https://github.com/fannheyward/coc-pyright) | 1.1.395 | Python 类型检查、补全和跳转 | 在 `.py` 中按 `D` 看类型，`;cd` 看诊断。`:CocCommand pyright.restartserver` 重启 Python 服务。 |
| **coc-sh** · [josa42/coc-sh](https://github.com/josa42/coc-sh) | 1.2.4 | Shell 脚本补全、符号跳转和诊断 | 打开 `.sh`，在函数调用处按 `gd`，用 `:CocCommand sh.version` 查看版本。 |
| **coc-yaml** · [neoclide/coc-yaml](https://github.com/neoclide/coc-yaml) | 1.9.1 | 根据 YAML Schema 补全字段并检查结构 | 在 YAML 文件执行 `:CocCommand yaml.selectSchema` 选择匹配的结构定义，再用 `;cd` 检查问题。 |
| **coc-json** · [neoclide/coc-json](https://github.com/neoclide/coc-json) | 1.9.2 | JSON 和 JSONC 的补全、校验与格式化 | `;l=` 格式化，`;co` 列出字段。需要对键排序时执行 `:CocCommand json.sort`。 |
| **coc-xml** · [fannheyward/coc-xml](https://github.com/fannheyward/coc-xml) | 1.14.1 | 用 Java 和 LemMinX 提供 XML 语言服务 | 本机将 `*.launch` 识别为 XML。打开后用 `;co` 看节点大纲，`;cd` 查诊断，`;l=` 格式化。 |
| **coc-vimlsp** · [iamcco/coc-vim](https://github.com/iamcco/coc-vim) | 0.13.1 | Vimscript 补全、诊断和定义跳转 | 按 `;.` 打开 `init.vim`，在 Vim 函数调用上试 `gd`，用 `;co` 查看符号。 |
| **coc-snippets** · [neoclide/coc-snippets](https://github.com/neoclide/coc-snippets) | 3.4.0 | 展开代码片段并在占位符间跳转 | `:CocCommand snippets.editSnippets` 编辑当前语言的片段。插入模式用 `Ctrl+L` 展开，`Ctrl+J` 展开或跳到下一项，片段内用 `Ctrl+K` 回到上一项。 |

### Vimspector 功能键

| 开始或继续 | 暂停 | 重启 | 切换断点 | 单步跳过 | 单步进入 | 跳出函数 | 重置调试界面 | 停止 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `F5` | `F6` | `F7` | `F8` | `F9` | `F10` | `F11` | `F12` | `F17` |

`F17` 是配置中的实际键名，终端能否发送这个键取决于键盘和终端设置。这里只核对了映射，未启动项目调试会话。

## 15–22　移动、编辑、分屏与终端

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 15 | **vim-easymotion** · [easymotion/vim-easymotion](https://github.com/easymotion/vim-easymotion) | 用屏幕上的字母标记快速跳转 | 普通模式按 `f` 再输入一个字符，在当前行双向查找。按 `t` 再输入两个字符，跨窗口查找。出现多个标记时按目标标记跳转。 |
| 16 | **vim-asterisk** · [haya14busa/vim-asterisk](https://github.com/haya14busa/vim-asterisk) | 用光标下的词或选中文本发起搜索，首次搜索保留光标位置 | `*` 向前、`#` 向后搜完整单词，`g*`、`g#` 允许部分匹配。用 `n`、`N` 跳转，`;/` 清除搜索高亮。 |
| 17 | **nerdcommenter** · [preservim/nerdcommenter](https://github.com/preservim/nerdcommenter) | 根据文件类型添加或取消注释 | 普通或可视模式按退格键切换注释。多行选区会检查所有行，C 文件自定义分隔符为 `/**` 和 `*/`。 |
| 18 | **tabular** · [godlygeek/tabular](https://github.com/godlygeek/tabular) | 按分隔符对齐多行文本 | 按 `V` 选中几行赋值语句，输入 `:Tabularize /=` 回车。选区范围由 Neovim 自动填入。用 `:Tabularize /:` 可按冒号对齐。 |
| 19 | **indentLine** · [Yggdroot/indentLine](https://github.com/Yggdroot/indentLine) | 显示缩进参考线 | 配置限定文件类型为 `cpp`、`python`、`sh`、`vim`。用 `:IndentLinesToggle` 切换。 |
| 20 | **vim-smoothie** · [psliwka/vim-smoothie](https://github.com/psliwka/vim-smoothie) | 平滑滚动页面 | `Ctrl+D` 或 `Ctrl+N` 向下半屏，`Ctrl+U` 向上半屏。用 `PageDown`、`PageUp` 整页滚动。 |
| 21 | **vim-zoom** · [dhruvasagar/vim-zoom](https://github.com/dhruvasagar/vim-zoom) | 临时放大一个分屏并恢复原布局 | 有多个分屏时按 `;z` 放大，再按一次恢复。也可按 `Ctrl+W` 后按 `m`，放大时状态栏显示 `(ZOOM)`。 |
| 22 | **vim-floaterm** · [voldikss/vim-floaterm](https://github.com/voldikss/vim-floaterm) | 在浮窗里运行 Shell 和命令 | 普通模式和终端模式都用 `F1` 显示或隐藏。`:FloatermNew` 新建，`:FloatermNext`、`:FloatermPrev` 切换。浮窗宽 85%、高 90%。 |

## 23–26　Git 工作流

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 23 | **vim-gitgutter** · [airblade/vim-gitgutter](https://github.com/airblade/vim-gitgutter) | 行号旁用 `+`、`~`、`-` 标记新增、修改、删除 | 默认键位已关闭。用 `:GitGutterNextHunk`、`:GitGutterPrevHunk` 跳转改动块，`:GitGutterPreviewHunk` 预览当前块。 |
| 24 | **vim-fugitive** · [tpope/vim-fugitive](https://github.com/tpope/vim-fugitive) | 在编辑器内运行 Git 命令 | `:Git` 查看状态，`:Git blame` 逐行查看提交来源，`:Gdiffsplit` 分屏查看当前文件差异。 |
| 25 | **neogit** · [NeogitOrg/neogit](https://github.com/NeogitOrg/neogit) | 在独立标签页管理暂存、提交与分支 | `;gg` 或 `:Neogit` 打开。面板内 `Tab` 展开差异，`s` 暂存，`u` 取消暂存，`c` 打开提交菜单，`?` 看帮助，`q` 关闭。 |
| 26 | **diffview.nvim** · [sindrets/diffview.nvim](https://github.com/sindrets/diffview.nvim) | 分栏审阅多个文件的差异和历史，已接入 Neogit | `:DiffviewOpen` 看工作区差异，`:DiffviewOpen --cached` 看暂存内容，`:DiffviewFileHistory %` 查当前文件历史，`:DiffviewClose` 关闭。 |

**审阅一次改动**　先用 `:GitGutterPreviewHunk` 在原处看改动，再按 `;gg` 打开 Neogit。用 `Tab` 展开文件，定位到要提交的改动块按 `s`，最后执行 `:DiffviewOpen --cached` 复核暂存内容。

## 27–28　Markdown 与专注阅读

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 27 | **markdown-preview.nvim** · [iamcco/markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) | 在浏览器中实时预览 Markdown，支持公式和图表 | 打开 `.md` 后执行 `:MarkdownPreview`，结束用 `:MarkdownPreviewStop`。已关闭自动启动和切换文件时自动关闭。 |
| 28 | **limelight.vim** · [junegunn/limelight.vim](https://github.com/junegunn/limelight.vim) | 淡化当前段落以外的文字 | `:Limelight` 开启，`:Limelight 0.7` 指定淡化程度，`:Limelight!` 关闭。也可先选中一段再执行。 |

> **预览范围**　本机设置了 `g:mkdp_open_to_the_world = 1`。按已安装版本的 `app/server.js`，启动预览后服务会监听 `0.0.0.0`，其他能连到该端口的设备也可能访问预览。预览私有文档前，可先在当前会话执行 `:let g:mkdp_open_to_the_world = 0`，再启动预览。已启动的预览需先停止。

## 29–36　状态栏、主题、图标和依赖

| 编号 | 插件与来源 | 作用 | 基础用法 |
| --- | --- | --- | --- |
| 29 | **vim-airline** · [vim-airline/vim-airline](https://github.com/vim-airline/vim-airline) | 显示编辑模式、文件、位置、诊断等状态 | 自动显示。`:AirlineRefresh` 刷新，`:AirlineToggle` 切换。配置在 tmux 外还启用顶部的缓冲区标签栏。 |
| 30 | **vim-airline-themes** · [vim-airline/vim-airline-themes](https://github.com/vim-airline/vim-airline-themes) | 提供 Airline 专用配色 | `:AirlineTheme` 查看状态栏主题，`:AirlineTheme base16_twilight` 恢复本机配置。 |
| 31 | **challenger-deep** · [challenger-deep-theme/vim](https://github.com/challenger-deep-theme/vim) | 当前默认的编辑器配色 | 执行 `:colorscheme challenger_deep` 切回。安装别名用连字符，配色命令用下划线。 |
| 32 | **gruvbox** · [morhetz/gruvbox](https://github.com/morhetz/gruvbox) | 已安装的备用配色 | `:colorscheme gruvbox` 临时切换，已配置深色高对比度和斜体。重启后默认仍为 Challenger Deep。 |
| 33 | **nvim-colorizer.lua** · [norcalli/nvim-colorizer.lua](https://github.com/norcalli/nvim-colorizer.lua) | 直接显示颜色值对应的色彩 | 所有文件类型启用。试写 `#ff8800` 或 `rgb(0,128,255)` 查看效果，`:ColorizerToggle` 切换。 |
| 34 | **vim-devicons** · [ryanoasis/vim-devicons](https://github.com/ryanoasis/vim-devicons) | 给 Vimscript 插件提供文件图标 | 在 Startify 和 NERDTree 中查看图标，`:echo WebDevIconsGetFileTypeSymbol('main.cpp')` 可单独测试。终端字体需支持对应字形。 |
| 35 | **nvim-web-devicons** · [nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | 为 Telescope 等 Lua 插件提供图标和高亮 | 通常自动调用。用 `:lua print(require('nvim-web-devicons').get_icon('main.cpp', 'cpp'))` 查看图标和高亮组。 |
| 36 | **plenary.nvim** · [nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | 提供路径、异步任务等 Lua 公共功能 | 使用 Telescope、Neogit 等插件时自动调用。写 Lua 时可用 `:lua print(require('plenary.path'):new('init.vim'):absolute())` 查看当前目录下该文件名对应的绝对路径。 |

## 已注释的 4 项

以下声明都在 `init.vim` 里被注释，本次启动未加载。表中只说明原本的用途，相关命令和按键当前不生效。

| 插件与来源 | 作用和使用方式 | 本机情况 |
| --- | --- | --- |
| **vim-markdown** · [preservim/vim-markdown](https://github.com/preservim/vim-markdown) | 编辑 Markdown 时提供语法和标题折叠等支持 | 未安装。上面的浏览器预览由独立插件提供。 |
| **hop.nvim** · [phaazon/hop.nvim](https://github.com/phaazon/hop.nvim) | 按字符提示跳转，保留的 `hop.lua` 将 `f`、`F`、`t`、`T` 设为行内跳转 | 未安装。普通模式下的 `f` 和 `t` 当前由 EasyMotion 接管。 |
| **vim-lsp-cxx-highlight** · [jackguo380/vim-lsp-cxx-highlight](https://github.com/jackguo380/vim-lsp-cxx-highlight) | 配合语言服务显示 C/C++ 语义高亮，打开匹配文件后自动工作 | 未安装。目录中保留了命名空间高亮设置。 |
| **copilot.vim** · [github/copilot.vim](https://github.com/github/copilot.vim) | GitHub Copilot 行内代码建议，启用后可用 `:Copilot setup` 登录 | 本地还留有插件目录，当前未加入 `runtimepath`。 |

## 核对结果与排查

- **按键覆盖**　普通模式的 `Ctrl+F` 最终执行 `:BLines`，整页向下请用 `PageDown`。`F10` 最终执行 Vimspector 单步进入。普通模式 `Tab`、`Shift+Tab` 切换缓冲区，插入模式下由 CoC 处理补全。
- **which-key 提示**　当前版本报告部分选项已弃用，`triggers = "auto"` 类型不匹配，映射仍按旧格式注册。可用 `:checkhealth which-key` 查看详情。菜单中退出提示写反了，实际 `;q` 执行 `:qa` 退出全部窗口，`;x` 执行 `:q` 关闭当前窗口。
- **Python 工具**　配置启用了 Flake8，并选择 autopep8 格式化。本次检查的 Shell 在 `PATH` 中未找到 `flake8` 和 `autopep8`。若 Python 检查或格式化失败，在实际项目环境中用 `:echo executable('flake8')` 和 `:echo executable('autopep8')` 核对，返回 1 表示可找到。
- **查看最终映射**　用 `:verbose nmap <C-F>`、`:verbose nmap <F10>`、`:verbose imap <Tab>` 查看绑定及来源。`:scriptnames` 可查看实际加载的脚本，`:CocInfo` 可检查 CoC。
- **配置位置**　以下路径相对 `~/.config/nvim/`。插件声明在 `init.vim`，通用按键在 `config/common/mappings.vim`，Leader 菜单在 `config/plug/which-key.lua`，语言设置在 `config/plug/coc.vim` 和 `coc-settings.json`，主题入口在 `config/common/themes.vim`。

本清单按启用的声明、本地仓库来源、运行时路径和 CoC 扩展清单交叉核对。另用临时配置副本启动 Neovim，检查了主要映射、文件类型、Tree-sitter 高亮和 CoC 加载情况。没有逐一运行交互式功能或修改原配置。
