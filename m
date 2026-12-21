From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] buildbox: 1.4.34 -> 1.4.37
Date: Mon, 21 Dec 2026 21:35:04 +0000
Message-ID: <605724.patch.7a0b4ba4e022@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/7a0b4ba4e022146d83b2aebd7f0f8dc2c7a2ac08
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index d975c71f6997..5f3695e51e09 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.4.34";
+  version = "1.4.37";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-J6qiSQIGvE8pFW7Sq0PgtOQMuvkVNiBXbVtw2q03byI=";
+    hash = "sha256-5mTzcTycQz+YVRDphEMaeXTcv7qY/lseNUjgbHOYp9E=";
   };
 
   nativeBuildInputs = [
