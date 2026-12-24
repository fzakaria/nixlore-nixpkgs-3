From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ourgroceries: 1.7.0 -> 1.7.1
Date: Thu, 24 Dec 2026 12:04:21 +0000
Message-ID: <606883.patch.1e089817ea33@nixpkgs.nixlore.dev>
In-Reply-To: <606883@nixpkgs.nixlore.dev>
References: <606883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606883/commits/1e089817ea33213f526f2247aa2d5f2d7b44b55d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ourgroceries/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ourgroceries/default.nix b/pkgs/development/python-modules/ourgroceries/default.nix
index d10baff8b67a..b3279db39c02 100644
--- a/pkgs/development/python-modules/ourgroceries/default.nix
+++ b/pkgs/development/python-modules/ourgroceries/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ourgroceries";
-  version = "1.7.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "py-our-groceries";
     tag = version;
-    hash = "sha256-+yBQhgXkS7VZNpIXhGFqad9w3hXbsSzIRJqbuHRqgdw=";
+    hash = "sha256-RqZTncDeMEFhHT5RSOPelZOCWD3hX5GklBwIy0QhQ+Q=";
   };
 
   build-system = [ setuptools ];
