From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.vim-addon-nix: error when opening a .nix file
Date: Sun, 14 Jun 2015 18:57:34 +0000
Message-ID: <8328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8328
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
1. Use nix-unstable
2. Install nixos.pkgs.vimHugeX
3. Install nixos.pkgs.vimPlugins.vim-addon-nix
4. Open a .nix file
5. Observe the following error:

```
Error detected while processing /nix/store/rx68gf8yszyxs7mzllgrbwvmy3nk8ik8-vimplugin-vim-addon-nix-2015-03-10/share/vim-plugins/vim-addon-nix/plugin/vim-addon-nix.vim:
line    8:
E117: Unknown function: funcref#Function
E15: Invalid expression: funcref#Function('vim_addon_nix#TagBasedCompletion')
line    9:
E117: Unknown function: funcref#Function
E15: Invalid expression: funcref#Function('vim_addon_nix#BuiltinsCompletion')
line   15:
E117: Unknown function: funcref#Function
E116: Invalid arguments for function actions#AddAction
Press ENTER or type command to continue

line   14:
E117: Unknown function: funcref#Function
E116: Invalid arguments for function on_thing_handler#AddOnThingHandler
line   22:
E117: Unknown function: vim_addon_completion#InoremapCompletions
line   14:
E117: Unknown function: funcref#Function
E116: Invalid arguments for function on_thing_handler#AddOnThingHandler
line   22:
E117: Unknown function: vim_addon_completion#InoremapCompletions
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8328
