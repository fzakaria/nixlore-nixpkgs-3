From: "Lionello Lunesu" <lio+git@lunesu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmd: 2.090.0 -> 2.091.0
Date: Sat, 01 Feb 2020 06:45:31 +0000
Message-ID: <78995.patch.8fb6f4ece78e@nixpkgs.nixlore.dev>
In-Reply-To: <78995@nixpkgs.nixlore.dev>
References: <78995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78995/commits/8fb6f4ece78ec25dd90d16b282849a1f5ea40289
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 62069b7c542d..c197fe24a332 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -2,10 +2,10 @@
 , makeWrapper, unzip, which, writeTextFile
 , curl, tzdata, gdb, darwin, git
 , targetPackages, ldc
-, version ? "2.090.0"
-, dmdSha256 ? "0c2q8nzdg1fw3k0ifqbs7zljpjaq9byxrkz99hp9jhjpvwyvzrd5"
-, druntimeSha256 ? "0xqvgv43aih24myp0rmzan6qcm398vxsl967vsdgzq8faxn0qpcs"
-, phobosSha256 ? "02wzhiwxg4qalp28x04p4jjmw3gvgxx4g9xiff35sa1s5m2wj0yw"
+, version ? "2.091.0"
+, dmdSha256 ? "064bi5nyznwlbzws82kqlp4b287az3v5n002nxrpxpsrgwgzacv9"
+, druntimeSha256 ? "1x7ya3mrbw5nzn85gsvaxphfk24v2c4799mxqy75a4hixk5f83xk"
+, phobosSha256 ? "1cdl5lg8v49g880sc0iisi0qzbwqpydk1xlxkrrw26f4135jcd7r"
 }:
 
 let
