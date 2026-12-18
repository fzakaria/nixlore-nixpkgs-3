From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcloudproviders: 0.4.1 -> 0.4.2
Date: Fri, 18 Dec 2026 23:59:34 +0000
Message-ID: <604455.patch.057f77b0a27d@nixpkgs.nixlore.dev>
In-Reply-To: <604455@nixpkgs.nixlore.dev>
References: <604455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604455/commits/057f77b0a27d604f274b5f80e47a359b7e5b2bcd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e4eb273c8ec5a1f5b9afc8176a00a27cf047678)
---
 pkgs/by-name/li/libcloudproviders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcloudproviders/package.nix b/pkgs/by-name/li/libcloudproviders/package.nix
index 41150139759f..a71e6df13c21 100644
--- a/pkgs/by-name/li/libcloudproviders/package.nix
+++ b/pkgs/by-name/li/libcloudproviders/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcloudproviders";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libcloudproviders/${lib.versions.majorMinor finalAttrs.version}/libcloudproviders-${finalAttrs.version}.tar.xz";
-    hash = "sha256-PhI/oqNPbf2ZiX6+X+w9+jXZz0sZLCj+f8kMWq+vz1s=";
+    hash = "sha256-k143aKflSaQP/IomwN5xnGw2rZwFWhPs7+PqmpvJ/qs=";
   };
 
   outputs = [
