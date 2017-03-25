From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Supertab (vim plugin) is broken in NixOS 17.03
Date: Sat, 25 Mar 2017 20:25:15 +0000
Message-ID: <24336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24336
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you use Supertab in your [vim_customizable conifguration or whatever](https://github.com/therealpxc/pxc.nix.d/blob/eff01d6549d4e09ad15acc84edbf1f8f155c14b0/profiles/elements/my-packages.nix#L51), you are interrupted with an error message every time you open Vim.

### Steps to reproduce
    /e/nixos   master *  vim                                                                    Sat 25 Mar 2017 01:14:53 PM MST
    Error detected while processing /nix/store/pq7dqsa2wg2p7l0mncl4zx2nw6kyc7d6-vimplugin-Supertab-2016-11-27/share/vim-plugins/Supertab/plugin/supertab.vim:
    line 1000:
    E475: Invalid argument: pumvisible() ? "\<C-P>" : "\<S-Tab>"
    Press ENTER or type command to continue

## Technical details

* System: NixOS: 17.03.git.15bf095 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: ["17.03.git.15bf09567f"](https://github.com/therealpxc/nixpkgs/tree/15bf09567f0f312ab9a64f9136301bc0f78108ed)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24336
