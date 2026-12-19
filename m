From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamescope: 3.17.1 -> 3.17.3
Date: Sat, 19 Dec 2026 09:28:11 +0000
Message-ID: <604579.patch.927cfbdf0c3d@nixpkgs.nixlore.dev>
In-Reply-To: <604579@nixpkgs.nixlore.dev>
References: <604579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604579/commits/927cfbdf0c3d4986756d2878cd76a88fa0335da7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 4dbc8dc923e4..a6f97f845c4b 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -64,14 +64,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gamescope";
-  version = "3.17.1";
+  version = "3.17.3";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "gamescope";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-+Yb96IjD21zitkviIWsoA6lycNfv9zkb2Q1Yk5xApQA=";
+    hash = "sha256-EG1ybkS7I9aCqmbGIZhnmY6V6MlMzY9AJwXhatNYmZ0=";
   };
 
   patches = [
