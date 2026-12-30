From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tornado: 6.6.1 -> 6.6.2
Date: Wed, 30 Dec 2026 03:37:39 +0000
Message-ID: <609261.patch.ed3bc9a2da26@nixpkgs.nixlore.dev>
In-Reply-To: <609261@nixpkgs.nixlore.dev>
References: <609261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609261/commits/ed3bc9a2da2656199267a689086df460fbb63b27
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tornadoweb/tornado/compare/v6.6.1...v6.6.2

Changelog: https://www.tornadoweb.org/en/stable/releases/v6.6.2.html
---
 pkgs/development/python-modules/tornado/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 8745f11dc78f..0c99a80bd022 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tornado";
-  version = "6.6.1";
+  version = "6.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tornadoweb";
     repo = "tornado";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zLPHjXsOq6ukwbbiN3983mecv+qUQgqZwI+Y5xMZEx4=";
+    hash = "sha256-+lAXZn7SbgODZKkOV01U6YEwH4H8iwcZLNiRZsEtKKQ=";
   };
 
   build-system = [ setuptools ];
