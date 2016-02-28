From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wring: init at 1.0.0
Date: Sun, 28 Feb 2016 16:21:53 +0000
Message-ID: <13551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13551
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built and tested on platform(s): NixOS 
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This is a small command-line tool I've written for extracting content from webpages, https://github.com/osener/wring

I've based the package off of [azure-cli](https://github.com/NixOS/nixpkgs/blob/26f221d6b62b24d48f79f22e7f12bb6ff10580da/pkgs/tools/virtualization/azure-cli/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13551
base-commit: a9d24cedeb3ba97a4e23ff93fadff32280ff0ab6
