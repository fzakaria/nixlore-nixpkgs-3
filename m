From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.canvasapi: 3.6.0 -> 3.7.0
Date: Sat, 19 Dec 2026 12:41:33 +0000
Message-ID: <604631.patch.81c39f251cc5@nixpkgs.nixlore.dev>
In-Reply-To: <604631@nixpkgs.nixlore.dev>
References: <604631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604631/commits/81c39f251cc502421b7d921e4e60dfc94f2dba2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/canvasapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/canvasapi/default.nix b/pkgs/development/python-modules/canvasapi/default.nix
index 2b1bc7a40bf9..4726678f9b59 100644
--- a/pkgs/development/python-modules/canvasapi/default.nix
+++ b/pkgs/development/python-modules/canvasapi/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "canvasapi";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ucfopen";
     repo = "canvasapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o89rt5Bwz71io1hYwTslm3Q1LMaB8trcfntNcXftF8Y=";
+    hash = "sha256-vLtWKBUXe58yT34wLSpBLMGkIEvy6bd/bOKB7qHecS0=";
   };
 
   build-system = [ setuptools ];
