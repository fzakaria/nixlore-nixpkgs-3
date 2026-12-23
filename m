From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trealla: 4.1.2 -> 4.2.10
Date: Wed, 23 Dec 2026 16:42:30 +0000
Message-ID: <606541.patch.baa1c5cff586@nixpkgs.nixlore.dev>
In-Reply-To: <606541@nixpkgs.nixlore.dev>
References: <606541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606541/commits/baa1c5cff58657c58bded42995af5dd33ae09bff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trealla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index 24ae6a441577..3a16f360cee4 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -24,13 +24,13 @@ assert lib.elem lineEditingLibrary [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "trealla";
-  version = "4.1.2";
+  version = "4.2.10";
 
   src = fetchFromGitHub {
     owner = "trealla-prolog";
     repo = "trealla-prolog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wa+czIR1PQysXHeH0vDhMfJ0IsmhKracXSfXySkHMiU=";
+    hash = "sha256-pzT2BA7Rgt3blCWA2SdYIr7frE5qHY+jFSD/hQLO+CU=";
   };
 
   postPatch = ''
