From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] qrcode: 0-unstable-2025-04-29 -> 0-unstable-2026-12-07
Date: Mon, 21 Dec 2026 21:34:00 +0000
Message-ID: <605724.patch.c450c27f26db@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/c450c27f26db083d36ef00852b99d55824e18391
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrcode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qr/qrcode/package.nix b/pkgs/by-name/qr/qrcode/package.nix
index af015347b069..a474451754d0 100644
--- a/pkgs/by-name/qr/qrcode/package.nix
+++ b/pkgs/by-name/qr/qrcode/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qrcode";
-  version = "0-unstable-2025-04-29";
+  version = "0-unstable-2026-12-07";
 
   src = fetchFromGitHub {
     owner = "qsantos";
     repo = "qrcode";
-    rev = "29140c67b69b79e5c8a52911489648853fddf85f";
-    hash = "sha256-WQeZB8G9Nm68mYmLr0ksZdFDcQxF54X0yJxigJZWvMo=";
+    rev = "936bdc9c73d06445915b069408aa9524be239b1e";
+    hash = "sha256-0EGVvvab2nnGEOQ5IgVYwYhXO2bfa4cu8pWycVRuuPU=";
   };
 
   strictDeps = true;
