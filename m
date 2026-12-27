From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charls: 2.4.5 -> 2.4.6
Date: Sun, 27 Dec 2026 04:14:20 +0000
Message-ID: <607902.patch.37eaf159b223@nixpkgs.nixlore.dev>
In-Reply-To: <607902@nixpkgs.nixlore.dev>
References: <607902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607902/commits/37eaf159b223185acee190da3c62993524e24caa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe84769ec9db81bfebd04b35e31299eaf1adf80d)
---
 pkgs/by-name/ch/charls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/charls/package.nix b/pkgs/by-name/ch/charls/package.nix
index 4ee6127bbc6b..21c5270881a2 100644
--- a/pkgs/by-name/ch/charls/package.nix
+++ b/pkgs/by-name/ch/charls/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "charls";
-  version = "2.4.5";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "team-charls";
     repo = "charls";
     tag = finalAttrs.version;
-    hash = "sha256-uVXgmVdGXmE3jEkRmNdaD+xjD/vY82QbmfhQ+YJDQtk=";
+    hash = "sha256-et45rRJZgwVehw5+tn/cULvT7hHaM6n8fA5e7OJSiic=";
   };
 
   postPatch = ''
