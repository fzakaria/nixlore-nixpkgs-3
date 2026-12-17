From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sby: 0.71 -> 0.72
Date: Thu, 17 Dec 2026 17:26:01 +0000
Message-ID: <603852.patch.833876ccc982@nixpkgs.nixlore.dev>
In-Reply-To: <603852@nixpkgs.nixlore.dev>
References: <603852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603852/commits/833876ccc982d9898e786eab5b8bc1f7f9503fef
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index a447841a2c89..61a5a2ad4b13 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -20,13 +20,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sby";
-  version = "0.71";
+  version = "0.72";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "sby";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cWkqWYZfW+TEv796GsJvQ3P/TGswltFFEmHpA0IIcjE=";
+    hash = "sha256-2WXSL6INLeDLmzwtX729Jb206PptYjjfGDNlidjVLto=";
   };
 
   postPatch = ''
