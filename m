From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.pymongo: 4.19.0 -> 4.20.3
Date: Thu, 31 Dec 2026 11:25:35 +0000
Message-ID: <609787.patch.9981a1e1327e@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/9981a1e1327e9cfa0e7a493aeb2c6407370722e7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112535.bERQ2if6UsbrkkiehQneazy2xjfrhp6_E8s2H22S-1c@z>

---
 pkgs/development/python-modules/pymongo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index 99dbffa4c6bd..872a09db9dfa 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymongo";
-  version = "4.19.0";
+  version = "4.20.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-python-driver";
     tag = finalAttrs.version;
-    hash = "sha256-erWtO+2/lNUgAkvcXzZ7vhtdrMGyrKad0wk0TQZ8I74=";
+    hash = "sha256-fttOJrCCawkGTMFujNxW/Jf5kUcCGUMHcUVBpneg9L4=";
   };
 
   build-system = [
