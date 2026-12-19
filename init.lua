vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.completeopt = {"menu", "menuone", "noselect"}
local caps = vim.lsp.protocol.make_client_capabilities()
caps.workspace.didChangeWatchedFiles.dynamicRegistration = false
vim.lsp.config("sourcekit", {
  cmd = {vim.env.XTENSA_LSP, "--default-workspace-type", "compilationDatabase",
    "--compilation-db-search-path", vim.env.XTENSA_COMPILE_DB},
  filetypes = {"swift"},
  root_markers = {"Package.swift"},
  capabilities = caps,
})
vim.api.nvim_create_autocmd("LspAttach", {callback = function(event)
  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if not client or client.name ~= "sourcekit" then return end
  local opts = {buffer = event.buf}
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  if client:supports_method("textDocument/completion") then
    vim.lsp.completion.enable(true, client.id, event.buf, {autotrigger = true})
    vim.keymap.set("i", "<C-Space>", vim.lsp.completion.get, opts)
  end
end})
vim.lsp.enable("sourcekit")
