From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greeclimate: 4.3.5 -> 4.3.6
Date: Sat, 19 Dec 2026 19:40:12 +0000
Message-ID: <604771.patch.943920fe73bf@nixpkgs.nixlore.dev>
In-Reply-To: <604771@nixpkgs.nixlore.dev>
References: <604771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604771/commits/943920fe73bf02f250b3c6feaef7031b40b1d92e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greeclimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index f1d2778510cd..46a01fe1d524 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "4.3.5";
+  version = "4.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "greeclimate";
     tag = "v${version}";
-    hash = "sha256-ohacWiKv++PW9xUdaXO7iAa2q4+LHgDQgQaePzDbV+I=";
+    hash = "sha256-FmMylYtfoKLyxPmCpHWomyz9U4OnP3qHHEsL95BoVTM=";
   };
 
   pythonRelaxDeps = [ "pycryptodome" ];
