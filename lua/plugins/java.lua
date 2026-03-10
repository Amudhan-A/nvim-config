return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",  -- only loads when you open a java file
    config = function()
      local jdtls = require("jdtls")

      local home = os.getenv("HOME")
      local workspace = home .. "/.local/share/nvim/jdtls-workspace/" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")

      local config = {
        cmd = {
          "jdtls",  -- mason installs this
        },
        root_dir = vim.fs.dirname(
          vim.fs.find({ "pom.xml", "build.gradle", ".git", "mvnw", "gradlew" }, { upward = true })[1]
        ),
        workspace = workspace,
      }

      jdtls.start_or_attach(config)
    end,
  },
}
