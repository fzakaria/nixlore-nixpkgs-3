From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camunda-modeler: 5.54.0 -> 5.55.0
Date: Tue, 22 Dec 2026 20:51:22 +0000
Message-ID: <606134.patch.3e0370f171b0@nixpkgs.nixlore.dev>
In-Reply-To: <606134@nixpkgs.nixlore.dev>
References: <606134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606134/commits/3e0370f171b0194095979b8d59f13b9453c64432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camunda-modeler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
index 063ae770942e..cde1ce8d99df 100644
--- a/pkgs/by-name/ca/camunda-modeler/package.nix
+++ b/pkgs/by-name/ca/camunda-modeler/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "camunda-modeler";
-  version = "5.54.0";
+  version = "5.55.0";
 
   src = fetchurl {
     url = "https://github.com/camunda/camunda-modeler/releases/download/v${version}/camunda-modeler-${version}-linux-x64.tar.gz";
-    hash = "sha256-vrDjwpLgepLXDoMR8knK/TSCnua7AUbIXlmME7tr7vg=";
+    hash = "sha256-BCOQGJmof2v52uKMdxBOhRO/6qyKcev7JidjWXFKlOY=";
   };
   sourceRoot = "camunda-modeler-${version}-linux-x64";
 
