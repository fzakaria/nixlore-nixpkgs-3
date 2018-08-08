From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl throws implementation cannot deal with > 32-bit integers
Date: Wed, 08 Aug 2018 12:16:25 +0000
Message-ID: <44717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44717
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
fetch url returns : error: implementation cannot deal with > 32-bit integers

### Steps to reproduce

in nixrepl after loading <nixpkgs>
pkgs.fetchurl { url = "https://s3.amazonaws.com/spectacle/downloads/Spectacle+1.2.zip"; sha256 = "07szhx043ixym8n15n5xn9g5mjf1r8zi28hgdbpyf07vrfymc0z1"; }
gives back:
error: implementation cannot deal with > 32-bit integers

my system is Darwin (macos 10.12.6)
unstable nix channel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44717
