From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] python3Packages.bandcamp-async-api: 0.3.0 -> 0.4.0
Date: Wed, 30 Sep 2026 16:36:50 +0000
Message-ID: <568727.patch.3fe49949ba65@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/3fe49949ba650fa22646273b670e6b113ffbb294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
