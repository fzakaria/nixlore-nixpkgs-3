From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.joserfc: 1.7.7 -> 1.8.0
Date: Wed, 30 Dec 2026 03:21:05 +0000
Message-ID: <609255.patch.a6610f3fb38b@nixpkgs.nixlore.dev>
In-Reply-To: <609255@nixpkgs.nixlore.dev>
References: <609255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609255/commits/a6610f3fb38be8993438c0d9268e2e4e67641e69
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/authlib/joserfc/compare/1.7.7...1.8.0

Changelog: https://github.com/authlib/joserfc/blob/1.8.0/docs/changelog.rst
---
 pkgs/development/python-modules/joserfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
index 658c294b3b1b..d20c7f30e7b7 100644
--- a/pkgs/development/python-modules/joserfc/default.nix
+++ b/pkgs/development/python-modules/joserfc/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "joserfc";
-  version = "1.7.7";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authlib";
     repo = "joserfc";
     tag = finalAttrs.version;
-    hash = "sha256-birvQGduuehzxZyZsZ1a6l9Y1yMgHKsJqS4MQNAam8E=";
+    hash = "sha256-50eY5YReOFkRaf/6yPJ+wI8QaPY75Nhu9af/3AjtZww=";
   };
 
   build-system = [ setuptools ];
