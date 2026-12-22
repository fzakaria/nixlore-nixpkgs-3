From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 3.4.0 -> 3.5.0
Date: Tue, 22 Dec 2026 12:19:05 +0000
Message-ID: <605966.patch.ea5dbb116a4b@nixpkgs.nixlore.dev>
In-Reply-To: <605966@nixpkgs.nixlore.dev>
References: <605966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605966/commits/ea5dbb116a4b50bbe993f29ff04e3345eb03f72c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index 5ef628d97020..331ccd3d48be 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "3.4.0";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wZ+M7VIauOKI5COxnV0llaPDYBdAGfw44fSyd5ZoPWQ=";
+    hash = "sha256-oMs4+qHzucpxfYWRbBdIUfXpLBlN0122j4pIiba93zA=";
   };
 
   build-system = [ setuptools ];
