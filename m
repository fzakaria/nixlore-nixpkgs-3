From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parca: 0.30.0 -> 0.30.1
Date: Sat, 19 Dec 2026 16:38:57 +0000
Message-ID: <604724.patch.54058236bc41@nixpkgs.nixlore.dev>
In-Reply-To: <604724@nixpkgs.nixlore.dev>
References: <604724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604724/commits/54058236bc4163360a02aec8953ad257c6c05c2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parca/package.nix b/pkgs/by-name/pa/parca/package.nix
index 5ad25dd42c41..0a22d3bc146d 100644
--- a/pkgs/by-name/pa/parca/package.nix
+++ b/pkgs/by-name/pa/parca/package.nix
@@ -10,13 +10,13 @@
   stdenv,
 }:
 let
-  version = "0.30.0";
+  version = "0.30.1";
 
   parca-src = fetchFromGitHub {
     owner = "parca-dev";
     repo = "parca";
     tag = "v${version}";
-    hash = "sha256-LSG8gHaN7wWPHzvbtK05xdDFjntGU5H4GaeRI99H+zI=";
+    hash = "sha256-j2/bYspAWeMrofClTBS9zA2K0ITbSUBB86B1Jhx32O8=";
   };
 
   ui = stdenv.mkDerivation (finalAttrs: {
