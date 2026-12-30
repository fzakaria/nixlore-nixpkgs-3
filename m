From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.qcoro: 0.12.0 -> 0.13.0
Date: Wed, 30 Dec 2026 18:38:22 +0000
Message-ID: <609529.patch.e20e930c8bad@nixpkgs.nixlore.dev>
In-Reply-To: <609529@nixpkgs.nixlore.dev>
References: <609529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609529/commits/e20e930c8bad6a6b80d239b1925c91b416fa3828
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danvratil/qcoro/compare/v0.12.0...v0.13.0
---
 pkgs/development/libraries/qcoro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
index 5ced44fa62ba..9c35c6ff0adb 100644
--- a/pkgs/development/libraries/qcoro/default.nix
+++ b/pkgs/development/libraries/qcoro/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qcoro";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structureAttrs = true;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "danvratil";
     repo = "qcoro";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NF+va2pS2NJt4OE+yfN/jVnfkueBdjoyg2lQJhMRWe4=";
+    hash = "sha256-+uArJ9wuq/Cu8/P81xktPLAs6GH13RFepqhdqOof0Jo=";
   };
 
   outputs = [
