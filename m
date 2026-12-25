From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhik: 0.5.1 -> 0.5.2
Date: Fri, 25 Dec 2026 23:04:27 +0000
Message-ID: <607432.patch.05f8349b9396@nixpkgs.nixlore.dev>
In-Reply-To: <607432@nixpkgs.nixlore.dev>
References: <607432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607432/commits/05f8349b9396d71076e297805c4d0f544b124634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
index e7235c693898..3ea9a64c907b 100644
--- a/pkgs/development/python-modules/pyhik/default.nix
+++ b/pkgs/development/python-modules/pyhik/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhik";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = "pyHik";
     tag = finalAttrs.version;
-    hash = "sha256-pMoFRloLoiidi9muFpkHTE+bLMIhZSCFoDZSO1CKGR8=";
+    hash = "sha256-03az82cqsFanwgKzu1mb8MO/EirSzBQ0D4iOAVsSXUM=";
   };
 
   build-system = [
