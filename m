From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspa: 2.0.51 -> 2.1.0
Date: Sat, 26 Dec 2026 13:39:43 +0000
Message-ID: <607640.patch.4e4e222622b4@nixpkgs.nixlore.dev>
In-Reply-To: <607640@nixpkgs.nixlore.dev>
References: <607640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607640/commits/4e4e222622b407288ae55ac1697958ff4d4faf24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raspa/package.nix b/pkgs/by-name/ra/raspa/package.nix
index b9f4d7f38239..636cbdb1bae0 100644
--- a/pkgs/by-name/ra/raspa/package.nix
+++ b/pkgs/by-name/ra/raspa/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "raspa";
-  version = "2.0.51";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "iRASPA";
     repo = "RASPA2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Bl+rDqEzYBRi0BuvuDTuXhaeNW4eifjCcouVmXuZcLk=";
+    hash = "sha256-a8z4y1OhU+BxOvvlGBqE+vDjQ6mmqAj3Zp775HX88BY=";
   };
 
   nativeBuildInputs = [
