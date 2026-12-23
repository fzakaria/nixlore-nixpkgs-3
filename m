From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: 1.15.1 -> 1.16.2
Date: Wed, 23 Dec 2026 09:06:11 +0000
Message-ID: <606325.patch.9d87d027f9d9@nixpkgs.nixlore.dev>
In-Reply-To: <606325@nixpkgs.nixlore.dev>
References: <606325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606325/commits/9d87d027f9d9fde4f4bc6f2a6db7742a7276228b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://obsidian.md/changelog/2026-12-22-desktop-v1.16.2/
---
 pkgs/by-name/ob/obsidian/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index f48d06fdad22..16b3f2121fbb 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -14,7 +14,7 @@
 }:
 let
   pname = "obsidian";
-  version = "1.15.1";
+  version = "1.16.2";
   appname = "Obsidian";
   meta = {
     description = "Powerful knowledge base that works on top of a local folder of plain text Markdown files";
@@ -40,17 +40,17 @@ let
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
-      hash = "sha256-CQdPBjXs82YwfYCND+wGwBqHoLzGbabTQSbO7ODrhRk=";
+      hash = "sha256-Isn7J0fOfJYOAwCHzD1vwqHkQCoJ/bguwTFIWjSFJ70=";
     };
 
     aarch64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}-arm64.tar.gz";
-      hash = "sha256-rMIZ5X4mMMSTbnZVEmVytiFn6gLC5m+MJclIrQcrTnA=";
+      hash = "sha256-1wxjDBeRGfb4kW5r3T6kGcrfLZEP4dTwYmvnTTK64Lg=";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
-      hash = "sha256-4Fx+PiJisUyWW7JG3LdKMPyQmL1mnkKVfE2feI0E/fQ=";
+      hash = "sha256-++FcA+IVJqVMincN5Ku7P6i5dxvbjbWmCExrDsUOyBw=";
     };
   };
 
