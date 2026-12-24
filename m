From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] lerc: 4.3.0 -> 4.3.1
Date: Thu, 24 Dec 2026 09:42:09 +0000
Message-ID: <606832.patch.adff18ec88b7@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/adff18ec88b7478b1712e0b032eb4c8ad5b30608
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094209.FSsKr1wxnbsMAgbl7j_QdhrTxICOvZ3rVMO9Me_sGnM@z>

Diff: https://github.com/esri/lerc/compare/v4.3.0...v4.3.1

Changelog: https://github.com/Esri/lerc/blob/v4.3.1/CHANGELOG.md
(cherry picked from commit cb2ffb56494d0d510deb29977bb27ffe459db394)
---
 pkgs/by-name/le/lerc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lerc/package.nix b/pkgs/by-name/le/lerc/package.nix
index 2faf809da3f8..3bbde25ad57a 100644
--- a/pkgs/by-name/le/lerc/package.nix
+++ b/pkgs/by-name/le/lerc/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lerc";
-  version = "4.3.0";
+  version = "4.3.1";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "esri";
     repo = "lerc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ClrsgFGJCYDQD3Aorjqa+THiN+UPzrR+SomOqButX8Q=";
+    hash = "sha256-GX6pgwlUaahm2WbTftb2KWr9EexXtsOcFYcPw23C3io=";
   };
 
   # Required to get the freebsd-ports patch to apply.
