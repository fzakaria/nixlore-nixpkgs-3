From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.edge-tts: 7.3.1 -> 7.4.1
Date: Thu, 26 Nov 2026 14:40:38 +0000
Message-ID: <593662.patch.a02b941c6289@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/a02b941c628996fa89c436113c1a06c63043da57
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144038.b1WQPA0Df6pWRf5QYhPnrwZFnNcZvQ4CrHLGM8ZYtHA@z>

---
 pkgs/development/python-modules/edge-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
index c4977eba6ba1..2d3ee4b202e2 100644
--- a/pkgs/development/python-modules/edge-tts/default.nix
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "edge-tts";
-  version = "7.3.1";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rany2";
     repo = "edge-tts";
     tag = version;
-    hash = "sha256-1Ji1IqOC3iB36N00Ud6LRXyAwRbUrm5iFd1MyCxkbVc=";
+    hash = "sha256-Ot8kMsIJYAxfMPGy631qHsMgyGZrR4FG9xyCy79Cv5k=";
   };
 
   build-system = [
