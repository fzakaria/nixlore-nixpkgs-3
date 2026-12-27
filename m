From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zathuraPkgs.zathura_pdf_mupdf: 2026.07.18 -> 2026.12.23
Date: Sun, 27 Dec 2026 03:17:23 +0000
Message-ID: <607876.patch.a197aeebd52e@nixpkgs.nixlore.dev>
In-Reply-To: <607876@nixpkgs.nixlore.dev>
References: <607876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607876/commits/a197aeebd52ec5534c5f8bb213258fcc6942a32f
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/pdf-mupdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
index 45ef09a11a12..c4a25dc1edc9 100644
--- a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
+++ b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
@@ -16,7 +16,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2026.07.18";
+  version = "2026.12.23";
   pname = "zathura-pdf-mupdf";
 
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura-pdf-mupdf";
     tag = finalAttrs.version;
-    hash = "sha256-zHqs+7Pu6ps4+PV/3rW1FETQVcat2QlPpUvwQXPHgV8=";
+    hash = "sha256-wIhi/KllzV3nFVnKImP+r56d/sbPqczJt7yhpdMJDHc=";
   };
 
   nativeBuildInputs = [
