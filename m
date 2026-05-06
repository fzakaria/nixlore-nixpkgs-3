From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybind11-stubgen: 2.5.5 -> 3.1.0
Date: Wed, 06 May 2026 06:32:22 +0000
Message-ID: <517152.patch.eb7f0a9e1894@nixpkgs.nixlore.dev>
In-Reply-To: <517152@nixpkgs.nixlore.dev>
References: <517152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517152/commits/eb7f0a9e18944e1eda91d3fd13c40a0c81820a99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11-stubgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11-stubgen/default.nix b/pkgs/development/python-modules/pybind11-stubgen/default.nix
index d8d5d6d562f9..08fb7afa370b 100644
--- a/pkgs/development/python-modules/pybind11-stubgen/default.nix
+++ b/pkgs/development/python-modules/pybind11-stubgen/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybind11-stubgen";
-  version = "2.5.5";
+  version = "3.1.0";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pybind";
     repo = "pybind11-stubgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J2LydgkiNQp+2/agwBCSTtr+Ci4zONLkHmnMLFBww24=";
+    hash = "sha256-oJpbIWCYI4s74aqJsoGOPXVP3haJw1SRPUjojv8r+EQ=";
   };
 
   # For testing purposes, the upstream source uses a shell script to build the pybind11
