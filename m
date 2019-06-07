From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphical iso: xorg fails to start in virtualbox with "screens found but none have a usable configuration"
Date: Fri, 07 Jun 2019 22:04:03 +0000
Message-ID: <62839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62839
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution seems to be some subset of the override here: https://github.com/matthewbauer/nixpkgs/blob/6de20a7fe4d076cadea078b77cd2bc3d52e409aa/nixos/modules/installer/virtualbox-demo.nix#L21 .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62839
