From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zathuraPkgs.zathura_pdf_poppler: 2026.07.18 -> 2026.12.22
Date: Sun, 27 Dec 2026 03:17:24 +0000
Message-ID: <607876.patch.6e54013c152d@nixpkgs.nixlore.dev>
In-Reply-To: <607876@nixpkgs.nixlore.dev>
References: <607876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607876/commits/6e54013c152d7d6292df37f9d2986c547054ce9b
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/pdf-poppler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/pdf-poppler/default.nix b/pkgs/applications/misc/zathura/pdf-poppler/default.nix
index 8050ed012d05..c43512dda743 100644
--- a/pkgs/applications/misc/zathura/pdf-poppler/default.nix
+++ b/pkgs/applications/misc/zathura/pdf-poppler/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura-pdf-poppler";
-  version = "2026.07.18";
+  version = "2026.12.22";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura-pdf-poppler";
     tag = finalAttrs.version;
-    hash = "sha256-yTNox1MH2wYwVUtIEQ3QoC6jKsTQSfQdltQaB+pkAgY=";
+    hash = "sha256-6JwVykPrktchNWE/QbXAevWuO0bVFNpKfhqPgYsJZn0=";
   };
 
   nativeBuildInputs = [
