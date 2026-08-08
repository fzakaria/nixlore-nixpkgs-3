From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/45] fcitx5-areca: 8.3.35 -> 8.3.39
Date: Sat, 08 Aug 2026 19:58:48 +0000
Message-ID: <550583.patch.d822a98d93b5@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/d822a98d93b583462c3c29fa6e93710f0c086124
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index 269d481f880c..16919910358c 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-areca";
-  version = "8.3.35";
+  version = "8.3.39";
 
   src = fetchFromGitHub {
     owner = "xhkzeroone";
     repo = "ArecaIME";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+el+wCo/TA5u3sqNywHCT0hQnx7KUU+7sBSPy/+sC4s=";
+    hash = "sha256-heucO1MqC7L2QTe2hBGxpi8JAqoNolSaMd3v/8nM/nU=";
     fetchSubmodules = true;
   };
 
