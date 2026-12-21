From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imagehash: 4.3.2 -> 5.0.3
Date: Mon, 21 Dec 2026 11:47:04 +0000
Message-ID: <605467.patch.a7588e5bb0cc@nixpkgs.nixlore.dev>
In-Reply-To: <605467@nixpkgs.nixlore.dev>
References: <605467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605467/commits/a7588e5bb0cc04976f23ce0179b919b0418c9018
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imagehash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagehash/default.nix b/pkgs/development/python-modules/imagehash/default.nix
index 717cf887ce32..8fdee51abbef 100644
--- a/pkgs/development/python-modules/imagehash/default.nix
+++ b/pkgs/development/python-modules/imagehash/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "imagehash";
-  version = "4.3.2";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JohannesBuchner";
     repo = "imagehash";
     tag = "v${version}";
-    hash = "sha256-/kYINT26ROlB3fIcyyR79nHKg9FsJRQsXQx0Bvl14ec=";
+    hash = "sha256-0m81d0/cjJXnIc4bO9fsuNAAf+tEeN21qpWoMwUSw4g=";
   };
 
   build-system = [ setuptools ];
