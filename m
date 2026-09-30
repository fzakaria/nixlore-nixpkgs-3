From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] python3Packages.aioslimproto: 3.6.12 -> 3.6.13
Date: Wed, 30 Sep 2026 16:36:31 +0000
Message-ID: <568727.patch.eb9e1293324d@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/eb9e1293324d9a9bba080be61abcfbdc72e256b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/aioslimproto/compare/3.6.12...3.6.13

Changelog: https://github.com/music-assistant/aioslimproto/releases/tag/3.6.13
---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 706944a2c09d..ba8ddf200292 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.6.12";
+  version = "3.6.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-y7On/Qyunmey3S4v2FsuBD6rmTMapd7D+aTBgtkRXjM=";
+    hash = "sha256-i1GRUPCGqcJWBoZnwQfDYM9lQkoXXaZeFJBnyvghPlc=";
   };
 
   nativeBuildInputs = [
