From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wolf-comm: 0.0.54 -> 0.0.55
Date: Tue, 29 Dec 2026 22:21:29 +0000
Message-ID: <609171.patch.c02711b186b9@nixpkgs.nixlore.dev>
In-Reply-To: <609171@nixpkgs.nixlore.dev>
References: <609171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609171/commits/c02711b186b9770a945395fa86fa1ebd97449363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wolf-comm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
index 77ea0db06acc..11368f88c3b5 100644
--- a/pkgs/development/python-modules/wolf-comm/default.nix
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wolf-comm";
-  version = "0.0.54";
+  version = "0.0.55";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janrothkegel";
     repo = "wolf-comm";
     tag = version;
-    hash = "sha256-RixJoXtyi3n+PStLeYHRUydL/iqfgVCSTBMn7HDHmRg=";
+    hash = "sha256-BaM1X8LUcRIfhC2CeXzw8SgPU2udXfSUg156Jbbx9o4=";
   };
 
   build-system = [ setuptools ];
