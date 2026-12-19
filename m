From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycdlib: 1.22.0 -> 1.23.0
Date: Sat, 19 Dec 2026 07:41:41 +0000
Message-ID: <604560.patch.b7b120a9592a@nixpkgs.nixlore.dev>
In-Reply-To: <604560@nixpkgs.nixlore.dev>
References: <604560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604560/commits/b7b120a9592a4d4913371c59364f53998cc279ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycdlib/default.nix b/pkgs/development/python-modules/pycdlib/default.nix
index 067d6c12853d..864601ae74a1 100644
--- a/pkgs/development/python-modules/pycdlib/default.nix
+++ b/pkgs/development/python-modules/pycdlib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pycdlib";
-  version = "1.22.0";
+  version = "1.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clalancette";
     repo = "pycdlib";
     tag = "v${version}";
-    hash = "sha256-YZ1o6wVvSF3Kvm1NvJ9FomAObLwwiaxLa1Xj9CuyeQc=";
+    hash = "sha256-WSep4pX6FiJBBrdjGkGyAdAmf/IouJdJS7FzUAZExSw=";
   };
 
   build-system = [ setuptools ];
