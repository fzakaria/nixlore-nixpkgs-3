From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] get_iplayer: 3.36 -> 3.37
Date: Wed, 30 Dec 2026 15:52:00 +0000
Message-ID: <609482.patch.341578f968b6@nixpkgs.nixlore.dev>
In-Reply-To: <609482@nixpkgs.nixlore.dev>
References: <609482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609482/commits/341578f968b6871f894d394805f4d0eb2d7f47ae
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ge/get_iplayer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/get_iplayer/package.nix b/pkgs/by-name/ge/get_iplayer/package.nix
index 22e5d8262c7f..571e8e296929 100644
--- a/pkgs/by-name/ge/get_iplayer/package.nix
+++ b/pkgs/by-name/ge/get_iplayer/package.nix
@@ -13,13 +13,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "get_iplayer";
-  version = "3.36";
+  version = "3.37";
 
   src = fetchFromGitHub {
     owner = "get-iplayer";
     repo = "get_iplayer";
-    rev = "v${version}";
-    hash = "sha256-O/mVtbudrYw0jKeSckZlgonFDiWxfeiVc8gdcy4iNBw=";
+    tag = "v${version}";
+    hash = "sha256-74BrTaS9VNlw/2D9AUyLxTiDzUab/IDtz2HtSylygRo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
