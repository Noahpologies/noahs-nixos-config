# home/neovim.nix
{ pkgs, ... }:
let
  physPython = pkgs.python3.withPackages (ps: with ps; [
    ipykernel
    numpy
    scipy
    matplotlib
    sympy
  ]);
in
{
  programs.neovim = {
    enable = true;
    withPython3 = true;

    plugins = with pkgs.vimPlugins; [
      catppuccin-nvim
      molten-nvim
      image-nvim
    ];

    extraPackages = with pkgs; [ imagemagick ];

    extraLuaPackages = ps: with ps; [ magick ];

    extraPython3Packages = ps: with ps; [
      pynvim
      jupyter-client
      cairosvg
      pnglatex
      plotly
      pyperclip
    ];

    initLua = ''
      vim.o.termguicolors = true

      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = false,
      })
      vim.cmd.colorscheme "catppuccin"

      -- inline images via kitty graphics protocol
      require("image").setup({
        backend = "kitty",
        max_width = 100,
        max_height = 12,
        max_height_window_percentage = math.huge,
        max_width_window_percentage = math.huge,
        window_overlap_clear_enabled = true,
      })

      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_auto_open_output = true
      vim.g.molten_virt_text_output = false
      vim.g.molten_wrap_output = true

      vim.g.mapleader = " "
      local map = vim.keymap.set
      map("n", "<leader>a", "ggVG<leader>r", { remap = true })
      map("n", "<leader>mi", ":MoltenInit<CR>", { silent = true })
      map("n", "<leader>e", ":MoltenEvaluateOperator<CR>", { silent = true })
      map("n", "<leader>ml", ":MoltenEvaluateLine<CR>", { silent = true })
      map("n", "<leader>mr", ":MoltenReevaluateCell<CR>", { silent = true })
      map("v", "<leader>r", ":<C-u>MoltenEvaluateVisual<CR>gv", { silent = true })
      map("n", "<leader>mo", ":noautocmd MoltenEnterOutput<CR>", { silent = true })
      map("n", "<leader>md", ":MoltenDelete<CR>", { silent = true })
    '';
  };

  # Declarative Jupyter kernel
  xdg.dataFile."jupyter/kernels/physics/kernel.json".text = builtins.toJSON {
    display_name = "physics";
    language = "python";
    argv = [
      "${physPython}/bin/python"
      "-m" "ipykernel_launcher"
      "-f" "{connection_file}"
    ];
  };
}
