From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scaleway-core: 2.12.0 -> 2.17.0
Date: Mon, 28 Dec 2026 06:02:26 +0000
Message-ID: <608360.patch.85528c8d5a9c@nixpkgs.nixlore.dev>
In-Reply-To: <608360@nixpkgs.nixlore.dev>
References: <608360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608360/commits/85528c8d5a9c1239c759f431954420297afe9bb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scaleway-core/default.nix b/pkgs/development/python-modules/scaleway-core/default.nix
index 7333c5bfa26b..10743bf3c0dd 100644
--- a/pkgs/development/python-modules/scaleway-core/default.nix
+++ b/pkgs/development/python-modules/scaleway-core/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scaleway-core";
-  version = "2.12.0";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-JvlCCy0RrOUGuwWcWqQdvRfCVtooNvkjpIBxb6NPOSY=";
+    hash = "sha256-emwdoGzT5halGHv2EjcleQsTWNB85jYjwX3akb/6GNY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
