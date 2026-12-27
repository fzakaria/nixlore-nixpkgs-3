From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightjar: 8.1.5 -> 8.1.6
Date: Sun, 27 Dec 2026 20:07:06 +0000
Message-ID: <608197.patch.f85f9b3529c1@nixpkgs.nixlore.dev>
In-Reply-To: <608197@nixpkgs.nixlore.dev>
References: <608197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608197/commits/f85f9b3529c1f4d0524e77a57f108b60b3d2cdfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightjar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
index b89b46cf9a66..e1d787878ffd 100644
--- a/pkgs/by-name/ni/nightjar/package.nix
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -74,7 +74,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nightjar";
-  version = "8.1.5";
+  version = "8.1.6";
 
   __structuredAttrs = true;
 
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "RamazanKara";
     repo = "nightjar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GbMvP7p/SCEYsgABTfjjl4mngX5rKwpX4V6lh1iLbfk=";
+    hash = "sha256-E2x2DHkFoGcQefsMvT0HUxtup8E89b6uppZFun7udno=";
     # patched SDL, can't use sdl3 from nixpkgs
     fetchSubmodules = true;
   };
