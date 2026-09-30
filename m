From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] python3Packages.aioslimproto: 3.6.13 -> 3.6.14
Date: Wed, 30 Sep 2026 16:36:50 +0000
Message-ID: <568727.patch.c4b7d6dab250@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/c4b7d6dab2503bc93405f26c865e28da58b909a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/aioslimproto/compare/3.6.13...3.6.14

Changelog: https://github.com/music-assistant/aioslimproto/releases/tag/3.6.14
---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index ba8ddf200292..db1bc4b897bf 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.6.13";
+  version = "3.6.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-i1GRUPCGqcJWBoZnwQfDYM9lQkoXXaZeFJBnyvghPlc=";
+    hash = "sha256-w9Lc4JS/xUGE6QTGcAZ7bjeJZ4mD3nDgxzXCHMi/shA=";
   };
 
   nativeBuildInputs = [
