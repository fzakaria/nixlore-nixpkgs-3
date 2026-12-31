From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] fcitx5-areca: 8.3.35 -> 8.3.39
Date: Thu, 31 Dec 2026 19:51:39 +0000
Message-ID: <609932.patch.96e26cdfbf40@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/96e26cdfbf4035380542bb29f3fd21d3dc21b8fb
X-GitHub-Login: bratfizyk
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
 
