From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appmenu-glib-translator: 25.04 -> 26.11.1
Date: Sat, 26 Dec 2026 10:33:09 +0000
Message-ID: <607585.patch.a262b9087a07@nixpkgs.nixlore.dev>
In-Reply-To: <607585@nixpkgs.nixlore.dev>
References: <607585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607585/commits/a262b9087a073e904a51af423f668321d871896b
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/compare/25.04...26.11.1
---
 pkgs/by-name/ap/appmenu-glib-translator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
index efb480c32452..fd031784d923 100644
--- a/pkgs/by-name/ap/appmenu-glib-translator/package.nix
+++ b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "appmenu-glib-translator";
-  version = "25.04";
+  version = "26.11.1";
 
   src = fetchFromGitLab {
     owner = "vala-panel-project";
     repo = "vala-panel-appmenu";
     tag = finalAttrs.version;
-    hash = "sha256-v5J3nwViNiSKRPdJr+lhNUdKaPG82fShPDlnmix5tlY=";
+    hash = "sha256-MdWog0c+XeZPtFY9Y1jJ4/TDWLApj7RQ9yjYv5fNImU=";
   };
 
   sourceRoot = "source/subprojects/appmenu-glib-translator";
