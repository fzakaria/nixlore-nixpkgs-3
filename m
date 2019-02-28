From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyunifi: 2.15 -> 2.16
Date: Thu, 28 Feb 2019 06:18:00 +0000
Message-ID: <56508.patch.c43ed9612893@nixpkgs.nixlore.dev>
In-Reply-To: <56508@nixpkgs.nixlore.dev>
References: <56508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56508/commits/c43ed9612893dd72aa857bba700f6efd08409f8a
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyunifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyunifi/default.nix b/pkgs/development/python-modules/pyunifi/default.nix
index 4169c2a22f9b..5d6bd8e04735 100644
--- a/pkgs/development/python-modules/pyunifi/default.nix
+++ b/pkgs/development/python-modules/pyunifi/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "pyunifi";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "cf2f9f538722447bded6b319a35c26ea088c51ccdbd3dec887210946c7992ebf";
+    sha256 = "10vwa3gz1y6gc3bij14sv1gqxhx28svajnrz0jqhwfzy0j1fqa0x";
   };
 
   propagatedBuildInputs = [ requests ];
