From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.calmsize: 0.1.3 -> 0.1.4
Date: Sat, 12 Dec 2026 15:20:18 +0000
Message-ID: <601400.patch.4ef6f25b334e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/4ef6f25b334ee527fe33ca8815b947468927d2a9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calmsize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/calmsize/default.nix b/pkgs/development/python-modules/calmsize/default.nix
index 10a55e2e2ff1..f46d34860c43 100644
--- a/pkgs/development/python-modules/calmsize/default.nix
+++ b/pkgs/development/python-modules/calmsize/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "calmsize";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Stonesjtu";
     repo = "calmsize";
     tag = version;
-    hash = "sha256-D4UMzgYq++w6+Od0t9mDP4S+3Tc/ME5++NOlozXXALQ=";
+    hash = "sha256-Vqopu6Ogc+YFDG6UoaEJ7M5DJWq9ZyGvOnURv7XJCEY=";
   };
 
   build-system = [ setuptools ];
