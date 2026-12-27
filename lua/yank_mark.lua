local M = {}
function M.sync(db_path, ms)
  local no_color = os.getenv("NO_COLOR") ~= nil
  local h = io.popen("sqlite3 " .. db_path .. " 'select url from marks order by url'")
  local rows = h and h:read("*a") or ""
  if h then h:close() end
  local prefix = no_color and "+ " or "\27[32m+ \27[0m"
  vim.highlight.on_yank({ timeout = ms or 150 })
  return "--- a/marks\n+++ b/marks\n" .. prefix .. rows
end
return M