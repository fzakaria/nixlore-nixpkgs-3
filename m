From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] python3Packages.yoto-api: 4.6.0 -> 4.6.1
Date: Wed, 30 Sep 2026 16:36:45 +0000
Message-ID: <568727.patch.e2e1578e6f06@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/e2e1578e6f06e4feae5184f8e2fa8b4bd47034ec
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163645.t7FxuMXaJofBX4bzufWrJsBg4V-lKPJDicbhqvanpmg@z>

Diff: https://github.com/cdnninja/yoto_api/compare/v4.6.0...v4.6.1

Changelog: https://github.com/cdnninja/yoto_api/releases/tag/v4.6.1
---
 pkgs/development/python-modules/yoto-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yoto-api/default.nix b/pkgs/development/python-modules/yoto-api/default.nix
index 7c77e8b137f3..17de7c75c554 100644
--- a/pkgs/development/python-modules/yoto-api/default.nix
+++ b/pkgs/development/python-modules/yoto-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yoto-api";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdnninja";
     repo = "yoto_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cOMGr8+2tM8aiiP9peOhJphpJAR9NOfcC0+sTlAXzmM=";
+    hash = "sha256-i7ooY1pCVxsI9Yi3b1Pirjxr6Su1Wb8Oecxl3EM2/DQ=";
   };
 
   build-system = [ setuptools ];
