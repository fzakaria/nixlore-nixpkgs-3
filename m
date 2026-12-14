From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhik: 0.5.0 -> 0.5.1
Date: Mon, 14 Dec 2026 06:48:57 +0000
Message-ID: <602223.patch.f1ecf465ad00@nixpkgs.nixlore.dev>
In-Reply-To: <602223@nixpkgs.nixlore.dev>
References: <602223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602223/commits/f1ecf465ad00eef7331336e4214cc458d1afe286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
index d283c963e55c..e7235c693898 100644
--- a/pkgs/development/python-modules/pyhik/default.nix
+++ b/pkgs/development/python-modules/pyhik/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhik";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = "pyHik";
     tag = finalAttrs.version;
-    hash = "sha256-TYBrP2CoXb41AaIhhRBA0fZvim9CWkv5ZyldSS7GH+s=";
+    hash = "sha256-pMoFRloLoiidi9muFpkHTE+bLMIhZSCFoDZSO1CKGR8=";
   };
 
   build-system = [
