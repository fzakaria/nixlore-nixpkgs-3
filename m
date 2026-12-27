From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zathuraPkgs.zathura_djvu: 2026.07.18 -> 2026.12.22
Date: Sun, 27 Dec 2026 03:17:22 +0000
Message-ID: <607876.patch.8288dd8797ae@nixpkgs.nixlore.dev>
In-Reply-To: <607876@nixpkgs.nixlore.dev>
References: <607876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607876/commits/8288dd8797ae552629a6e08027c12c7df7813985
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/djvu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/djvu/default.nix b/pkgs/applications/misc/zathura/djvu/default.nix
index 89b8b9dea396..43385500de93 100644
--- a/pkgs/applications/misc/zathura/djvu/default.nix
+++ b/pkgs/applications/misc/zathura/djvu/default.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura-djvu";
-  version = "2026.07.18";
+  version = "2026.12.22";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura-djvu";
     tag = finalAttrs.version;
-    hash = "sha256-NKINOR4lptZsXncvra7rGHd+825vLlxF/PEP+q48OH8=";
+    hash = "sha256-ESgsbrV2ZWoOhwzDwM7aWeRv6fFWJjLiae55BuPiftU=";
   };
 
   nativeBuildInputs = [
