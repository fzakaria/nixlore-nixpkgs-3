From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-areca: 6.0.1 -> 8.3.35
Date: Sat, 19 Dec 2026 06:26:28 +0000
Message-ID: <604539.patch.3263f46d45ee@nixpkgs.nixlore.dev>
In-Reply-To: <604539@nixpkgs.nixlore.dev>
References: <604539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604539/commits/3263f46d45ee3abe13e5c1d13cd17f5772d06632
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index 549bc54ac4ad..269d481f880c 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-areca";
-  version = "6.0.1";
+  version = "8.3.35";
 
   src = fetchFromGitHub {
     owner = "xhkzeroone";
     repo = "ArecaIME";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ud7dwE912TN8z3CWtzuVxygYAB4xV5mBo83SyrUUt+0=";
+    hash = "sha256-+el+wCo/TA5u3sqNywHCT0hQnx7KUU+7sBSPy/+sC4s=";
     fetchSubmodules = true;
   };
 
