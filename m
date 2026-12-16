From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: 4.4 -> 4.4.4
Date: Wed, 16 Dec 2026 11:58:04 +0000
Message-ID: <603164.patch.c483b5e1fdfb@nixpkgs.nixlore.dev>
In-Reply-To: <603164@nixpkgs.nixlore.dev>
References: <603164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603164/commits/c483b5e1fdfb73c762d41ba8c1d679f7223b4b68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index c8595cf25cd5..088e52efeeb3 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "4.4";
+  version = "4.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     tag = version;
-    hash = "sha256-8vf3wa5kVJ+5dHGUO5ZTY8PmSO+yMk6tWCXwm8/jqss=";
+    hash = "sha256-3qEkU0lj2GLOVsu4ZfJ7RLBGjttsi1Q0LPtYIQUscUs=";
   };
 
   build-system = [
