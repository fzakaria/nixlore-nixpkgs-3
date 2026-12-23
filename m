From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.dragon-media-backend: 0.90.1 -> 0.91.0
Date: Wed, 23 Dec 2026 00:50:28 +0000
Message-ID: <606225.patch.e2c29dc8615a@nixpkgs.nixlore.dev>
In-Reply-To: <606225@nixpkgs.nixlore.dev>
References: <606225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606225/commits/e2c29dc8615a339ed87a34f941d45fe1e5d5dafd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/dragon-media-backend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/dragon-media-backend/default.nix b/pkgs/kde/misc/dragon-media-backend/default.nix
index 5ab912e1fc67..1e40ca749d0f 100644
--- a/pkgs/kde/misc/dragon-media-backend/default.nix
+++ b/pkgs/kde/misc/dragon-media-backend/default.nix
@@ -12,11 +12,11 @@
 }:
 mkKdeDerivation rec {
   pname = "dragon-media-backend";
-  version = "0.90.1";
+  version = "0.91.0";
 
   src = fetchurl {
     url = "mirror://kde/unstable/dragon-media-backend/dragon-media-backend-${version}.tar.xz";
-    hash = "sha256-rM7IOynQpVz09w3hvDKz19h2/nbAM/2pSjdukYHC2aM=";
+    hash = "sha256-ODt8BNIiuMFerMGe+xqWgpjtblofYv1M63QFDx6ir64=";
   };
 
   extraNativeBuildInputs = [
