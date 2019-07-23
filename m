From: "Alexander Sosedkin" <monk@unboiled.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nixpkgs: 0.2.3 -> 0.2.4
Date: Tue, 23 Jul 2019 22:28:49 +0000
Message-ID: <65317.patch.2e8aa4f9ff02@nixpkgs.nixlore.dev>
In-Reply-To: <65317@nixpkgs.nixlore.dev>
References: <65317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65317/commits/2e8aa4f9ff028c34cf22c8caf3b81f87e502124a
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nixpkgs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index 75dcf9b32c4c..66e8bb2a735a 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "nixpkgs";
-  version = "0.2.3";
+  version = "0.2.4";
   disabled = ! pythonAtLeast "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "12ycbv31g4qv14aq6hfb85hhx026lgvzqfsrkpzb64na0c1yjcvn";
+    sha256 = "0dlvq4bpamhlva86042wlc0xxfsxlpdgm2adfb1c6y3vjgbm0nvd";
   };
 
   buildInputs = [ pbr ];
