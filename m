From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halo: 2.27.4 -> 2.28.0
Date: Fri, 18 Dec 2026 13:09:33 +0000
Message-ID: <604206.patch.afa137d53bf6@nixpkgs.nixlore.dev>
In-Reply-To: <604206@nixpkgs.nixlore.dev>
References: <604206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604206/commits/afa137d53bf6f5ce04669a479155ebb2603cf549
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
index d0e47cedd4d2..53524a3d4b09 100644
--- a/pkgs/by-name/ha/halo/package.nix
+++ b/pkgs/by-name/ha/halo/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "halo";
-  version = "2.27.4";
+  version = "2.28.0";
   src = fetchurl {
     url = "https://github.com/halo-dev/halo/releases/download/v${finalAttrs.version}/halo-${finalAttrs.version}.jar";
-    hash = "sha256-7g8ShMPbJ9CbeXcDX7Cotch4q6RuH5AXJ8fdz9gKA9w=";
+    hash = "sha256-/fEyf5ValxtzOGhHHlqOPqwl9snbQUFRGgAAjYHRKAg=";
   };
 
   nativeBuildInputs = [
