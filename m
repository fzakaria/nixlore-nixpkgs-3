From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix version according to the manual
Date: Sat, 24 Feb 2018 11:10:50 +0000
Message-ID: <35463.patch.73004032b57b@nixpkgs.nixlore.dev>
In-Reply-To: <35463@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463/commits/73004032b57bce715011d2274784e9d6d4df150d
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/zsdcc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
index ae4119fc1d45..613ada8cd039 100644
--- a/pkgs/development/compilers/sdcc/zsdcc.nix
+++ b/pkgs/development/compilers/sdcc/zsdcc.nix
@@ -3,8 +3,8 @@
 # https://github.com/z88dk/z88dk/blob/master/src/zsdcc/readme.md
 
 sdcc.overrideAttrs (oldAttrs: rec {
-  version = "20180224";
-  name = "zsdcc-Unstable-${version}"; # ${oldAttrs.version}
+  version = "2018-02-24";
+  name = "zsdcc-unstable-${version}"; # ${oldAttrs.version}
 
   meta = oldAttrs.meta // {
     description = "SDCC with z88dk patches";
