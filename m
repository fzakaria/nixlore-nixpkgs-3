From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.23.4 -> 0.25.0
Date: Tue, 22 Dec 2026 21:22:59 +0000
Message-ID: <606150.patch.33731480bbce@nixpkgs.nixlore.dev>
In-Reply-To: <606150@nixpkgs.nixlore.dev>
References: <606150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606150/commits/33731480bbce5d303b899e3071f8fdd0cdc0652d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index c268114845cb..ff0c262d9b8a 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.23.4";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-+iOULAtsXCZ8/mOp5jExOLzejS+U0tEjjDRDeKiNjDU=";
+    hash = "sha256-6WFUwQIhqY7k4r2hyM3ro1UB44MPIZUYOzGSx1xY1Jk=";
   };
 
   build-system = [ setuptools ];
