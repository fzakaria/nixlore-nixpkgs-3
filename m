From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream: 1.2.3 -> 1.2.4
Date: Wed, 23 Dec 2026 15:46:46 +0000
Message-ID: <606524.patch.f4ee976c4705@nixpkgs.nixlore.dev>
In-Reply-To: <606524@nixpkgs.nixlore.dev>
References: <606524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606524/commits/f4ee976c47057c4e2911e0284068868338d1e9b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index a4780920cae2..a34a59e93a4c 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -41,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "appstream";
-  version = "1.2.3";
+  version = "1.2.4";
 
   outputs = [
     "out"
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ximion";
     repo = "appstream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SNVM2luS/bgxg0JfxuSQNel3SaKTu9ZTbJ14vV8V1jo=";
+    hash = "sha256-DSgcS9GyVMMt5DRg1xi+MLU3WT8tXvZe57BGe1taeTs=";
   };
 
   patches = [
