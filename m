From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greeclimate: 4.3.6 -> 4.5.0
Date: Fri, 01 Jan 2027 03:47:19 +0000
Message-ID: <610040.patch.e063932eda6a@nixpkgs.nixlore.dev>
In-Reply-To: <610040@nixpkgs.nixlore.dev>
References: <610040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610040/commits/e063932eda6a95a5aa9dff79022726fa9237a718
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greeclimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index 46a01fe1d524..928028a9a672 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "4.3.6";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "greeclimate";
     tag = "v${version}";
-    hash = "sha256-FmMylYtfoKLyxPmCpHWomyz9U4OnP3qHHEsL95BoVTM=";
+    hash = "sha256-+zwgYLF5ytYhgFHTLnkwRHaOnHTrg1n6mEVblqlqPiA=";
   };
 
   pythonRelaxDeps = [ "pycryptodome" ];
