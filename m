From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] python3Packages.bandcamp-async-api: 0.3.0 -> 0.4.0
Date: Wed, 30 Sep 2026 16:36:37 +0000
Message-ID: <568727.patch.dc5ddb428370@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/dc5ddb4283702f6c46d06dfa0b1a94991e552330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163637.9qGsnYzirojYtKlMoRxl5QWDpUiq4KxQe6XUGtPaJxs@z>

Diff: https://github.com/ALERTua/bandcamp_async_api/compare/0.3.0...0.4.0
---
 .../development/python-modules/bandcamp-async-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
index 9ec9569231fd..60f9afb56804 100644
--- a/pkgs/development/python-modules/bandcamp-async-api/default.nix
+++ b/pkgs/development/python-modules/bandcamp-async-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bandcamp-async-api";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ALERTua";
     repo = "bandcamp_async_api";
     tag = finalAttrs.version;
-    hash = "sha256-MEMJcHR5/2RvkAIBjBuePOQ5vEu7hs+vTi8DO5nRY4o=";
+    hash = "sha256-kh8txPn6sunfwJpYfxkYyxAjxt+fPyjIzMbVROpUdr0=";
   };
 
   build-system = [
