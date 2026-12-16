From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scaleway: 2.14.0 -> 2.17.0
Date: Wed, 16 Dec 2026 06:55:34 +0000
Message-ID: <603088.patch.df2d222a70f1@nixpkgs.nixlore.dev>
In-Reply-To: <603088@nixpkgs.nixlore.dev>
References: <603088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603088/commits/df2d222a70f1dfb09a74ceabab575e85f43a28cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
index 0d0aae064efa..6a6ac8244d72 100644
--- a/pkgs/development/python-modules/scaleway/default.nix
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway";
-  version = "2.14.0";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-1hgAlQz23TyZdecb+2amOe3Vo4Eo8r212pjBs8BL6Fs=";
+    hash = "sha256-emwdoGzT5halGHv2EjcleQsTWNB85jYjwX3akb/6GNY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
