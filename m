From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warn upon setting several boot.kernelPackages
Date: Fri, 22 Mar 2019 09:10:18 +0000
Message-ID: <58117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Would it be possible to have a warning/failure/merge conf when several boot.kernelPackages are set ? I've been bitten by this a few times :'(
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/kernel.nix#L37

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58117
