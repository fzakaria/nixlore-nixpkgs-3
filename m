From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dux-qt-runtime: 0.4.86 -> 0.4.88
Date: Sat, 19 Dec 2026 09:54:33 +0000
Message-ID: <604588.patch.9f8d23222654@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/9f8d23222654c98c70c4df1264cf6e3471cda708
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-qt-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-qt-runtime/package.nix b/pkgs/by-name/du/dux-qt-runtime/package.nix
index 217df5fcfe05..2a0a6440305d 100644
--- a/pkgs/by-name/du/dux-qt-runtime/package.nix
+++ b/pkgs/by-name/du/dux-qt-runtime/package.nix
@@ -25,7 +25,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dux-qt-runtime";
-  version = "0.4.86";
+  version = "0.4.88";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-qt-runtime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w2xhmaGgSvensKfn1RTLUoeaVEB30nbIJywbBdGs9JI=";
+    hash = "sha256-ga7RRl7UNim7U1njkKj+go7AUKtOcBIGhhi5tOse1xA=";
   };
 
   dontWrapQtApps = true;
