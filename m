From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Yade: init at 2017.01a
Date: Mon, 26 Jun 2017 10:19:37 +0000
Message-ID: <26873.patch.c5e01177c671@nixpkgs.nixlore.dev>
In-Reply-To: <26873@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873/commits/c5e01177c671743a5d6f510756f670ba4c8198ab
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/yade/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
index b3f5e833766d..dbbde6bb00f6 100644
--- a/pkgs/applications/science/physics/yade/default.nix
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -32,8 +32,6 @@ let
 in 
 
 
-  inherit minieigen;
-
   stdenv.mkDerivation rec {
 
     name = "yade-${version}";
@@ -101,7 +99,7 @@ in
     src = fetchurl
     {
       url = "https://launchpad.net/yade/trunk/yade-1.00.0/+download/yade-2017.01a.tar.gz";
-      md5 = "29f83f12f6cdacfd24f1928d90f72906";
+      sha512 = "0133afa759a6061db99b2e0f4b1081122fc6ddda13a0163389ec2f51c95e658dc148ffd43d19d908c7bfb6af2f01d1f614c1f3bba411fbf5b289898a5dd284a9";
     };
 
     patches = [ ./cmake.patch ];
