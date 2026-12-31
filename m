From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: 3.17.3 -> 3.17.4
Date: Thu, 31 Dec 2026 16:41:46 +0000
Message-ID: <609896.patch.00332a8ebfb0@nixpkgs.nixlore.dev>
In-Reply-To: <609896@nixpkgs.nixlore.dev>
References: <609896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609896/commits/00332a8ebfb0f98d0250cfac35de53e4d977a5e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index a6f97f845c4b..d135b67730c8 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -64,14 +64,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gamescope";
-  version = "3.17.3";
+  version = "3.17.4";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "gamescope";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-EG1ybkS7I9aCqmbGIZhnmY6V6MlMzY9AJwXhatNYmZ0=";
+    hash = "sha256-mdW1r8axYUV5w8s7ylVIdu/aPxE6+o99KKgdNxqp4o8=";
   };
 
   patches = [
