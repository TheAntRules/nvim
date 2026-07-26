return {
  "xeluxee/competitest.nvim",
  dependencies = "MunifTanjim/nui.nvim",
  config = function()
    require("competitest").setup({
      compile_command = {
        cpp = { exec = "g++", args = { "-O3", "-Wall", "$(FNAME)", "-o", "$(FNOEXT)" } },
        java = { exec = "javac", args = { "$(FNAME)" } },
      },
      run_command = {
        cpp = { exec = "./$(FNOEXT)" },
        python = { exec = "python3", args = { "$(FNAME)" } },
        java = { exec = "java", args = { "$(FNOEXT)" } },
      },
    })
  end,
  keys = {
    { "<leader>tr", "<cmd>CompetiTest run<CR>", desc = "Run Testcases" },
    { "<leader>ta", "<cmd>CompetiTest add_testcase<CR>", desc = "Add Testcase" },
  },
}
