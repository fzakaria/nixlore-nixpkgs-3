From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.entsoe-apy: 1.2.0 -> 1.3.0
Date: Wed, 23 Dec 2026 09:39:29 +0000
Message-ID: <606329.patch.d0f277bee4e3@nixpkgs.nixlore.dev>
In-Reply-To: <606329@nixpkgs.nixlore.dev>
References: <606329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606329/commits/d0f277bee4e31a9b65be6a3e49a9a40137520e98
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entsoe-apy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/entsoe-apy/default.nix b/pkgs/development/python-modules/entsoe-apy/default.nix
index f0ec823bad6f..5d0f650f2190 100644
--- a/pkgs/development/python-modules/entsoe-apy/default.nix
+++ b/pkgs/development/python-modules/entsoe-apy/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "entsoe-apy";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "berrij";
     repo = "entsoe-apy";
     tag = "v${version}";
-    hash = "sha256-I4M5IwQ/5o+LnHNMjpEM2Cjh81sq8oudDS05CleQXG8=";
+    hash = "sha256-mX+MHHCZKVDV/xcRPkjWQnEkYlDor5D4FKyo179jJpQ=";
   };
 
   pyproject = true;
