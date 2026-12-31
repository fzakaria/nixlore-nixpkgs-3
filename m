From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gassist-text: 0.1.0 -> 0.2.1
Date: Thu, 31 Dec 2026 14:58:55 +0000
Message-ID: <609854.patch.4dab0698f22e@nixpkgs.nixlore.dev>
In-Reply-To: <609854@nixpkgs.nixlore.dev>
References: <609854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609854/commits/4dab0698f22ec1066ffbc022e77c53d71b5ac63a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/gassist_text/compare/0.1.0...0.2.1

Changelog: https://github.com/tronikos/gassist_text/releases/tag/0.2.1
---
 pkgs/development/python-modules/gassist-text/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gassist-text/default.nix b/pkgs/development/python-modules/gassist-text/default.nix
index 4f5910c49ea1..9ba7ca99938b 100644
--- a/pkgs/development/python-modules/gassist-text/default.nix
+++ b/pkgs/development/python-modules/gassist-text/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gassist-text";
-  version = "0.1.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "gassist_text";
     tag = finalAttrs.version;
-    hash = "sha256-KrlStBYsE8PwAH7C7WzLezLffBFcmj/1cA0YJq/hkkU=";
+    hash = "sha256-3GMa9x12URcfDuPOZdUn/Zwali4AoG+t6ifSHHFwJnQ=";
   };
 
   __darwinAllowLocalNetworking = true;
