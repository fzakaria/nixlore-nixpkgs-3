From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: 4.4 -> 4.4.3
Date: Wed, 16 Dec 2026 11:58:04 +0000
Message-ID: <603164.patch.0cb7d0a5dd74@nixpkgs.nixlore.dev>
In-Reply-To: <603164@nixpkgs.nixlore.dev>
References: <603164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603164/commits/0cb7d0a5dd742fc59dd578ddd5d24b1136322359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index c8595cf25cd5..04908687e063 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "4.4";
+  version = "4.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     tag = version;
-    hash = "sha256-8vf3wa5kVJ+5dHGUO5ZTY8PmSO+yMk6tWCXwm8/jqss=";
+    hash = "sha256-+iYIynmknE9RL8Bh7KddeGub+8EHMvZFJf+nc6ZseCo=";
   };
 
   build-system = [
