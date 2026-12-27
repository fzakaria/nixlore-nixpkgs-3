From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ucsmsdk: 0.9.27 -> 0.9.28
Date: Sun, 27 Dec 2026 04:28:30 +0000
Message-ID: <607906.patch.2c8f639fabc8@nixpkgs.nixlore.dev>
In-Reply-To: <607906@nixpkgs.nixlore.dev>
References: <607906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607906/commits/2c8f639fabc81eeafc03ed7036d9f2491e4f6807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ucsmsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ucsmsdk/default.nix b/pkgs/development/python-modules/ucsmsdk/default.nix
index a3520f5ec4d4..424d7a4aaf8f 100644
--- a/pkgs/development/python-modules/ucsmsdk/default.nix
+++ b/pkgs/development/python-modules/ucsmsdk/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ucsmsdk";
-  version = "0.9.27";
+  version = "0.9.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CiscoUcs";
     repo = "ucsmsdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5X7ixOI6ZrB0Vd1A4f/05mr9BgwqC95nKFfyvBvQyQA=";
+    hash = "sha256-L26f4vr2mbZi6wPDWwUBG/qHY0SLxrZR7R1OVrzZDLU=";
   };
 
   build-system = [ setuptools ];
