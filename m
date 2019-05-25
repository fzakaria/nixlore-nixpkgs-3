From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: move ./pkgs/misc/vim-plugins/update.py to maintainers/scripts/ ?
Date: Sat, 25 May 2019 16:20:48 +0000
Message-ID: <62062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62062
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
move ./pkgs/misc/vim-plugins/update.py to maintainers/scripts/ for consistency ? 

also it would be nice to be able to remove the generated file pkgs/misc/vim-plugins/generated.nix while still having the script functional ? I often have some changes in it and when rebasing I just want to skip this file but I end up doing repeated `git checkout channels/nixos-unstable -- pkgs/misc/vim-plugins/generated.nix; git rebase --continue`


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62062
