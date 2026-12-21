From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.21 -> 2.0.22
Date: Mon, 21 Dec 2026 10:05:13 +0000
Message-ID: <605409.patch.c247b62f5702@nixpkgs.nixlore.dev>
In-Reply-To: <605409@nixpkgs.nixlore.dev>
References: <605409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605409/commits/c247b62f57027c9340be9732968fc23c3ea22669
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 0452a4e56188..f7c32fcd8718 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.21";
+  version = "2.0.22";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Z4N/Ui/P68LT5rO0bEHM2qWGx54nvZxEqjoc4cGGm8U=";
+    hash = "sha256-U3rVMancGi0bxPNdokobzCWF6E7g7jJzw9HsN810qF8=";
   };
 
   nativeBuildInputs = [
