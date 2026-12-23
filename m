From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 35.0.5 -> 35.0.7
Date: Wed, 23 Dec 2026 00:37:16 +0000
Message-ID: <606223.patch.c992318fd667@nixpkgs.nixlore.dev>
In-Reply-To: <606223@nixpkgs.nixlore.dev>
References: <606223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606223/commits/c992318fd6679d1d39096489f97e5a4b09bdfab0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud-releases/desktop/compare/v35.0.5...v35.0.7

Changelog: https://github.com/nextcloud/desktop/releases/tag/v35.0.7
(cherry picked from commit 65c4d0cb858374d31b4990759867936c7d90cf50)
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index f7e228c43b60..76ecace2273e 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "35.0.5";
+  version = "35.0.7";
 
   outputs = [
     "out"
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fs3vNxlAPYbTdxBJ6ECF3le8oyMQqB/hZi1LmjljmyI=";
+    hash = "sha256-RPgZ5/exJQdAv0QlkWb85fG43uuSYg08O+wgdChr3gM=";
   };
 
   __structuredAttrs = true;
