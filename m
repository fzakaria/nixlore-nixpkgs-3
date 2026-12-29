From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.environs: 15.3.0 -> 15.3.1
Date: Tue, 29 Dec 2026 15:19:02 +0000
Message-ID: <608971.patch.f352b8e4e621@nixpkgs.nixlore.dev>
In-Reply-To: <608971@nixpkgs.nixlore.dev>
References: <608971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608971/commits/f352b8e4e621cdca8411a6be55ca3f847171e54f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/environs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/environs/default.nix b/pkgs/development/python-modules/environs/default.nix
index 9ed9a0c20340..fab909981ea6 100644
--- a/pkgs/development/python-modules/environs/default.nix
+++ b/pkgs/development/python-modules/environs/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "environs";
-  version = "15.3.0";
+  version = "15.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sloria";
     repo = "environs";
     tag = finalAttrs.version;
-    hash = "sha256-uh3UPzdxHjhXpw0frpQZ8RURu0t4xqoEfM59FIQUrcY=";
+    hash = "sha256-gEcuj+9dlwgjEQJTJ8Ygw/umg36O47g0wJPsnQTF+uU=";
   };
 
   build-system = [ flit-core_3 ];
