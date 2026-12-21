From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbot: 3.1.0 -> 3.1.1
Date: Mon, 21 Dec 2026 14:46:36 +0000
Message-ID: <605569.patch.549d265d72b9@nixpkgs.nixlore.dev>
In-Reply-To: <605569@nixpkgs.nixlore.dev>
References: <605569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605569/commits/549d265d72b98ff35e73a8528751fc827480cd1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/blacklanternsecurity/bbot/releases/tag/v3.1.1
---
 pkgs/by-name/bb/bbot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index 123210663375..815b460d3ca7 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "bbot";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XhfM8gI5p7ZOPn+mnB4Rg/VEieXk1FLjdwa8YoHcSeI=";
+    hash = "sha256-YVQbEsBiLbKAI9d3ebXAmROd0aJQBsZGkxk2MX+qW1E=";
   };
 
   pythonRelaxDeps = [
