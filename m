From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maven: 3.10.2 -> 3.10.3
Date: Thu, 10 Dec 2026 15:34:08 +0000
Message-ID: <600379.patch.e077ba7c0d20@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379/commits/e077ba7c0d200a433b86682f41ef0b43aead2c39
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153408.VH0_cC72A4tQ9Ywaus1c5-A5kJgyAo-uOo34uCD-6lM@z>

---
 pkgs/by-name/ma/maven/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 2c81a0eca705..3bea4d94154c 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maven";
-  version = "3.10.2";
+  version = "3.10.3";
 
   src = fetchurl {
     url = "mirror://apache/maven/maven-3/${finalAttrs.version}/binaries/apache-maven-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-i6ExIXlCQ+YE28pQQ59q5knOYCZ1oWcSlVb9UClHskk=";
+    hash = "sha256-sXAOGzhsN68xuER0nDO0eLcHRkava9fzme7eR1OBdqE=";
   };
 
   sourceRoot = ".";
