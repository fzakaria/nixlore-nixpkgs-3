From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-generator: 2.1.10 -> 2.1.11
Date: Thu, 24 Dec 2026 01:29:27 +0000
Message-ID: <606730.patch.fa0b5703db63@nixpkgs.nixlore.dev>
In-Reply-To: <606730@nixpkgs.nixlore.dev>
References: <606730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606730/commits/fa0b5703db633692922bac3682f6228d1659fe2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index 963973a63415..d14082dfa414 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.10";
+  version = "2.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-ocUxujPvzZNJlG2voNThYYF1sPqhoBl+QxB+1FYskXk=";
+    hash = "sha256-g04uGqDfjOgddy8wUP3AJWq+0ZcJxLT66oW/G0cnPhg=";
   };
 
   build-system = [ setuptools ];
