From: "Gabriel Adomnicai" <gabesoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Package name update
Date: Sat, 02 Sep 2017 19:30:54 +0000
Message-ID: <28904.patch.b7993a48513f@nixpkgs.nixlore.dev>
In-Reply-To: <28904@nixpkgs.nixlore.dev>
References: <28904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28904/commits/b7993a48513f98eb7346c9b54551c974a9fd8db0
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mmake/default.nix b/pkgs/tools/misc/mmake/default.nix
index 1da6184e1410..d8be852a765c 100644
--- a/pkgs/tools/misc/mmake/default.nix
+++ b/pkgs/tools/misc/mmake/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildGoPackage, fetchFromGitHub, fetchhg, fetchbzr, fetchsvn }:
 
 buildGoPackage rec {
-  name = "mmake-unstable-${version}";
+  name = "mmake-${version}";
   version = "1.2.0";
 
   goPackagePath = "github.com/tj/mmake";
