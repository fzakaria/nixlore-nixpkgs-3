From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scaleway: 2.14.0 -> 2.16.0
Date: Wed, 16 Dec 2026 06:55:34 +0000
Message-ID: <603088.patch.a11548ea9406@nixpkgs.nixlore.dev>
In-Reply-To: <603088@nixpkgs.nixlore.dev>
References: <603088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603088/commits/a11548ea94062317d48f8459715ac1d2c5713d4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway/default.nix b/pkgs/development/python-modules/scaleway/default.nix
index 0d0aae064efa..d643c1d97422 100644
--- a/pkgs/development/python-modules/scaleway/default.nix
+++ b/pkgs/development/python-modules/scaleway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway";
-  version = "2.14.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-1hgAlQz23TyZdecb+2amOe3Vo4Eo8r212pjBs8BL6Fs=";
+    hash = "sha256-iqg98EvtagFI04Z7R1pKQPn4MCRDgsgCzo9aCZd/BqU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
