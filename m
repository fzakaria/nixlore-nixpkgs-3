From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjson5: 2.0.1 -> 2.1.0
Date: Thu, 17 Dec 2026 07:41:02 +0000
Message-ID: <603557.patch.2bee376a32fa@nixpkgs.nixlore.dev>
In-Reply-To: <603557@nixpkgs.nixlore.dev>
References: <603557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603557/commits/2bee376a32fa7d923bd949ff0ff40d48593f52a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kijewski/pyjson5/compare/v2.0.1...v2.1.0

Changelog: https://github.com/Kijewski/pyjson5/blob/v2.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyjson5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
index bfe65a44282c..f55b4ffc4d22 100644
--- a/pkgs/development/python-modules/pyjson5/default.nix
+++ b/pkgs/development/python-modules/pyjson5/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyjson5";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kijewski";
     repo = "pyjson5";
     tag = "v${version}";
-    hash = "sha256-SonObL4watru9+YDiw4K7Mo5BOKWmhp1R/IZ54H9Db0=";
+    hash = "sha256-dNaU3MMdUp0D8Hcl6vAKnBiYTMbs42lHAHELn+Q6Bcs=";
     fetchSubmodules = true;
   };
 
