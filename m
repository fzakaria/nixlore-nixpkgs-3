From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodbus: 3.16.3 -> 3.17.0
Date: Mon, 28 Dec 2026 06:17:00 +0000
Message-ID: <608363.patch.a4475b000508@nixpkgs.nixlore.dev>
In-Reply-To: <608363@nixpkgs.nixlore.dev>
References: <608363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608363/commits/a4475b000508aae9be7e786c77c5a46cc3396e8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 76c4e7e44879..c820965ffe02 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymodbus";
-  version = "3.16.3";
+  version = "3.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = "pymodbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0SP9Dm2Kedm6ozjlqydHGNi1O/DwIOTXk6WQUQcLtzo=";
+    hash = "sha256-nkX8EtQ0WeU/X72FElqm2/ZdPrwt247PBu3Z6SbU/xw=";
   };
 
   __darwinAllowLocalNetworking = true;
