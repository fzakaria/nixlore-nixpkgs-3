From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-argos: 1.19.5 -> 1.19.7
Date: Wed, 30 Dec 2026 14:23:17 +0000
Message-ID: <609453.patch.17071a528c01@nixpkgs.nixlore.dev>
In-Reply-To: <609453@nixpkgs.nixlore.dev>
References: <609453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609453/commits/17071a528c01e8698c5654ba8213fed365ac50a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mopidy-argos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mopidy-argos/package.nix b/pkgs/by-name/mo/mopidy-argos/package.nix
index c054c7af7fc7..d2c67abca02f 100644
--- a/pkgs/by-name/mo/mopidy-argos/package.nix
+++ b/pkgs/by-name/mo/mopidy-argos/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-argos";
-  version = "1.19.5";
+  version = "1.19.7";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "orontee";
     repo = "argos";
     tag = "v${version}";
-    hash = "sha256-ijBAC1iobb64NPbvg/b1NIp/rXZpTemE0ewLVs4DFvM=";
+    hash = "sha256-2pPvwuNpzrclJroQT3y2TqFa0GvzvvNXkWeuHvyOV+g=";
   };
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py
