From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.janome: 0.5.3 -> 0.6.0
Date: Mon, 28 Dec 2026 00:55:17 +0000
Message-ID: <608285.patch.beed8bc5cb06@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/beed8bc5cb06553ee24dd898f0145a4042c4f731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/janome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/janome/default.nix b/pkgs/development/python-modules/janome/default.nix
index f5767da0f225..9f491cb8f635 100644
--- a/pkgs/development/python-modules/janome/default.nix
+++ b/pkgs/development/python-modules/janome/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "janome";
-  version = "0.5.3";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mocobeta";
     repo = "janome";
     tag = finalAttrs.version;
-    hash = "sha256-DsL0mAMROC1WdaEkYftea6ZQI5sxH/STQiWeOpWL/c8=";
+    hash = "sha256-DNYflFhlHEJy14xH4vKka0PUBJMyZ5nOJx8FOHb9G2c=";
   };
 
   build-system = [ hatchling ];
