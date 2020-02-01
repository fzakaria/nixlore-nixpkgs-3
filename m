From: "Lionello Lunesu" <lio+git@lunesu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dmd: 2.085.1 -> 2.090.0
Date: Sat, 01 Feb 2020 06:45:30 +0000
Message-ID: <78995.patch.5ea30d7afe55@nixpkgs.nixlore.dev>
In-Reply-To: <78995@nixpkgs.nixlore.dev>
References: <78995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78995/commits/5ea30d7afe5531bebfa521be0db516182a1e67a7
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 6cae1fa073b3..62069b7c542d 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -2,10 +2,10 @@
 , makeWrapper, unzip, which, writeTextFile
 , curl, tzdata, gdb, darwin, git
 , targetPackages, ldc
-, version ? "2.085.1"
-, dmdSha256 ? "0ccidfcawrcwdpfjwjiln5xwr4ffp8i2hwx52p8zn3xmc5yxm660"
-, druntimeSha256 ? "109f2glsqrlshk06761xlw4r5v22mivp873cq9g5gcax3g00k617"
-, phobosSha256 ? "0giispqqx8j8xg6c0hm7nx77bcahiwic8rvf12sws3sv5pizv8pr"
+, version ? "2.090.0"
+, dmdSha256 ? "0c2q8nzdg1fw3k0ifqbs7zljpjaq9byxrkz99hp9jhjpvwyvzrd5"
+, druntimeSha256 ? "0xqvgv43aih24myp0rmzan6qcm398vxsl967vsdgzq8faxn0qpcs"
+, phobosSha256 ? "02wzhiwxg4qalp28x04p4jjmw3gvgxx4g9xiff35sa1s5m2wj0yw"
 }:
 
 let
