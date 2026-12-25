From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopensprinkler: 0.7.22 -> 0.7.23
Date: Fri, 25 Dec 2026 23:36:07 +0000
Message-ID: <607444.patch.b0b05d6c3903@nixpkgs.nixlore.dev>
In-Reply-To: <607444@nixpkgs.nixlore.dev>
References: <607444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607444/commits/b0b05d6c3903beee65012fdde6d9a5140cd0264a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index aefb1b3e7064..915f40123886 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.22";
+  version = "0.7.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-jH/zZJxKdSFWlYDyLjI2UZFKx5WebNqWgnk2JeS1D0Y=";
+    hash = "sha256-VzSShZ1NdnMJ+NmOKf01YCjuYZbb5vtYPuvjPi3yC4w=";
   };
 
   build-system = [ setuptools ];
