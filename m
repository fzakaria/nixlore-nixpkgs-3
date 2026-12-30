From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-qt-runtime: 0.4.88 -> 0.4.93
Date: Wed, 30 Dec 2026 09:36:25 +0000
Message-ID: <609359.patch.f6ad4318c614@nixpkgs.nixlore.dev>
In-Reply-To: <609359@nixpkgs.nixlore.dev>
References: <609359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609359/commits/f6ad4318c6146424fbc1b296d1a2e3a79ef772c1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/duxlabs-dev/dux-qt-runtime/compare/v0.4.88...v0.4.93
---
 pkgs/by-name/du/dux-qt-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-qt-runtime/package.nix b/pkgs/by-name/du/dux-qt-runtime/package.nix
index 2a0a6440305d..f031304c356a 100644
--- a/pkgs/by-name/du/dux-qt-runtime/package.nix
+++ b/pkgs/by-name/du/dux-qt-runtime/package.nix
@@ -25,7 +25,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dux-qt-runtime";
-  version = "0.4.88";
+  version = "0.4.93";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-qt-runtime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ga7RRl7UNim7U1njkKj+go7AUKtOcBIGhhi5tOse1xA=";
+    hash = "sha256-AEsh801KLoJNgz1kHNE1107Luw0hVWtvSa66/la6k1g=";
   };
 
   dontWrapQtApps = true;
