From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpica-tools: 20260930 -> 20261217
Date: Wed, 23 Dec 2026 21:31:49 +0000
Message-ID: <606649.patch.f5312a27b9b6@nixpkgs.nixlore.dev>
In-Reply-To: <606649@nixpkgs.nixlore.dev>
References: <606649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606649/commits/f5312a27b9b62d67df96921786785b871f534393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acpica-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
index 6c789e80bb02..9938a2470967 100644
--- a/pkgs/by-name/ac/acpica-tools/package.nix
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "acpica-tools";
-  version = "20260930";
+  version = "20261217";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "open-acpica";
     repo = "acpica";
     tag = finalAttrs.version;
-    hash = "sha256-sUSikZrofGXMjiYG/5/bQCbtT9uSvM/0eeawZrLrm5M=";
+    hash = "sha256-3JTOZwiaFILArdml1d4AT2SLDMcNAxT3yRQtLhV3Ap4=";
   };
 
   nativeBuildInputs = [
