From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No colour in alacritty when installed via `configuration.nix`
Date: Thu, 17 Oct 2019 21:58:23 +0000
Message-ID: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is no colour in neovim in alacritty if alacritty is installed from `configuration.nix`. `alacritty` has to be installed via `nix-env` for colours to work.

**To Reproduce**
Steps to reproduce the behavior:
1. Install alacritty in `configuration.nix` only
2. Run neovim: no colours

Please keep in mind that I am using neovim as an example. The problem doesn't seem to be related to it in any way.

**Expected behavior**

Neovim has colours.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71300
