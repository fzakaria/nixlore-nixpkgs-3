From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: <nixpkgs/nixos/modules/installer/cd-dvd/system-tarball.nix> is broken
Date: Sun, 14 Apr 2019 02:56:47 +0000
Message-ID: <59434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59434
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The module fails to evaluate since we are calling `make-system-tarball.nix` without a required argument.

https://github.com/NixOS/nixpkgs/commit/4259f7575e5a715bf4001e22894ce95cdc06385a caused the regression. I'm not sure how to fix this.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59434
