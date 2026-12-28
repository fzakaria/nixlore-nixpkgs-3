From: "alejandro-angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pytho3Packages.python-roborock: remove pycryptodome relaxed constraint
Date: Mon, 28 Dec 2026 03:20:03 +0000
Message-ID: <608326.patch.bbf9f2bf56ce@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/bbf9f2bf56ce49e482c224449d2187a13cb1d9e5
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 2568ba3d1e7f..8c165fb5e586 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -41,10 +41,6 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "pycryptodome"
-  ];
-
   dependencies = [
     aiohttp
     aiomqtt
