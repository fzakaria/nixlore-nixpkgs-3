From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surelog: 1.87 -> 2.2
Date: Tue, 15 Dec 2026 16:34:25 +0000
Message-ID: <602846.patch.12b3e101366c@nixpkgs.nixlore.dev>
In-Reply-To: <602846@nixpkgs.nixlore.dev>
References: <602846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602846/commits/12b3e101366c398e9013e42c4e0463f453a1405b
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surelog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surelog/package.nix b/pkgs/by-name/su/surelog/package.nix
index 7847262e6cb8..dc0e900971a9 100644
--- a/pkgs/by-name/su/surelog/package.nix
+++ b/pkgs/by-name/su/surelog/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surelog";
-  version = "1.87";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "surelog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GnaLth2lnH6pCYZYbwsVpREgoGU0SVeDVltqnqBrwkw=";
+    hash = "sha256-TJRohB3QVLRJLA61bJWBP4SGuwaFN6q7A3c992yVlfk=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "SystemVerilog 2017 Pre-processor, Parser, Elaborator, UHDM Compiler";
+    description = "Mixed HDL (SV-2023 and VHDL-2019) Pre-processor, Parser, Elaborator, UHDM Compiler";
     homepage = "https://github.com/chipsalliance/Surelog";
     license = lib.licenses.asl20;
     mainProgram = "surelog";
