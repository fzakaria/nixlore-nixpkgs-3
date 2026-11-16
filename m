From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yoto-api: 4.6.0 -> 4.6.1
Date: Mon, 16 Nov 2026 23:03:17 +0000
Message-ID: <589220.patch.3ea1aa8ab589@nixpkgs.nixlore.dev>
In-Reply-To: <589220@nixpkgs.nixlore.dev>
References: <589220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589220/commits/3ea1aa8ab589ff429682dd80ab62498d90a4fa51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
