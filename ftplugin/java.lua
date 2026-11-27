local home = os.getenv 'HOME'

local opts = { noremap = true, silent = true }
local lsp_attach = function(client, bufnr)
  require('jdtls').setup_dap { hotcodereplace = 'auto' }
  opts.buffer = bufnr
end

local config = {
  cmd = {
    home .. '/.sdkman/candidates/java/21.0.8-tem/bin/java',
    '-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=1044',
    '-javaagent:' .. home .. '/.local/share/java/jdtls/lombok.jar',
    '-Declipse.application=org.eclipse.jdt.ls.core.id1',
    '-Dosgi.bundles.defaultStartLevel=4',
    '-Declipse.product=org.eclipse.jdt.ls.core.product',
    '-Dlog.protocol=true',
    '-Dlog.level=ALL',
    '-Xms1g',
    '-Xmx2G',
    '-jar',
    home .. '/.local/share/java/jdtls/plugins/org.eclipse.equinox.launcher_1.6.900.v20240613-2009.jar',
    '-configuration',
    home .. '/.local/share/java/jdtls/config_mac/',
    '-data',
    home .. '/.cache/jdtls/workspace/' .. vim.fn.fnamemodify(root_dir, ':p:h:t'),
  },
}
require('jdtls').start_or_attach(config)
