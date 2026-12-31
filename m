From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-generator: 2.1.11 -> 2.1.12
Date: Thu, 31 Dec 2026 13:21:34 +0000
Message-ID: <609823.patch.23b09677d335@nixpkgs.nixlore.dev>
In-Reply-To: <609823@nixpkgs.nixlore.dev>
References: <609823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609823/commits/23b09677d3351f75d6ba119e04f1609a1cbf6b60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamdual/ua-generator/compare/2.1.11...2.1.12

Changelog: https://github.com/iamdual/ua-generator/releases/tag/2.1.12
---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index d14082dfa414..92f46593e331 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.11";
+  version = "2.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-g04uGqDfjOgddy8wUP3AJWq+0ZcJxLT66oW/G0cnPhg=";
+    hash = "sha256-PedN7sxZ2Oc2l9/y7jIdWr6KBn9/OhPFGxflGWUi92w=";
   };
 
   build-system = [ setuptools ];
