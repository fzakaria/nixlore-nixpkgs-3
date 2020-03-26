From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Thu, 26 Mar 2020 19:08:51 +0000
Message-ID: <83443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the first commit. It's from another PR not yet merged.

Can someone tell me why I can call `nix-build -E 'with import <nixpkgs> {}; callPackage ./netboot.nix {}'`fine but if I try to build the module with `nixos-rebuild build` I get:
```
$ sudo nixos-rebuild switch -I nixpkgs=~/nixpkgs
building Nix...
building the system configuration...
error: file '/home/bbigras/nixpkgs/nixos/tests/vde1.ctl/.05386-00000' has an unsupported type
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83443
base-commit: 7ac738273dc7f112c80c7faa9638d7494cc88338
