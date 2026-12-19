local neogit = require("neogit")

neogit.setup({
  -- 【窗口模式】
  -- 建议用 "tab"，专注处理 git 事务；喜欢轻量感可以用 "floating"
  kind = "tab", 

  -- 【提交确认】
  -- 设为 true 则提交时不再弹窗询问 "Are you sure?"
  disable_commit_confirmation = true,

  -- 【自动刷新】
  -- 当你保存文件时，Neogit 面板自动刷新状态
  auto_refresh = true,

  -- 【集成配置】
  integrations = {
    -- 开启 Diffview 集成 (核心功能)
    diffview = true,  
  },

  -- 【Commit 编辑器设置】
  commit_editor = {
    kind = "split", -- 提交信息输入框以分屏形式打开
  },
})
