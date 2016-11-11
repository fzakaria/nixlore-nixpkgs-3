From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Fix molly-guard
Date: Fri, 11 Nov 2016 08:42:02 +0000
Message-ID: <20338.patch.b43cfa2cf67e@nixpkgs.nixlore.dev>
In-Reply-To: <20338@nixpkgs.nixlore.dev>
References: <20338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20338/commits/b43cfa2cf67eccf66c8293fd9b122b3d0e6569a9
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/molly-guard/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/molly-guard/default.nix b/pkgs/os-specific/linux/molly-guard/default.nix
index 3405d18a114f..ac083e545fed 100644
--- a/pkgs/os-specific/linux/molly-guard/default.nix
+++ b/pkgs/os-specific/linux/molly-guard/default.nix
@@ -1,11 +1,7 @@
 { stdenv, fetchurl, dpkg, busybox, systemd }:
 
 stdenv.mkDerivation rec {
-<<<<<<< HEAD
-  name = "molly-guard";
-=======
   name = "molly-guard-${version}";
->>>>>>> upstream/master
   version = "0.6.3";
 
   src = fetchurl {
