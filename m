From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] fcitx5-tokyonight: fix version date
Date: Thu, 21 May 2026 14:28:47 +0000
Message-ID: <522675.patch.128aaee7f9ef@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/128aaee7f9ef2275f9008374095e92f2d1cddd06
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ch4xer/fcitx5-Tokyonight/commit/f7454ab387d6b071ee12ff7ee819f0c7030fdf2c was made at 2023-12-17
---
 pkgs/by-name/fc/fcitx5-tokyonight/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-tokyonight/package.nix b/pkgs/by-name/fc/fcitx5-tokyonight/package.nix
index 3f6d551a58da..37d66d090aa2 100644
--- a/pkgs/by-name/fc/fcitx5-tokyonight/package.nix
+++ b/pkgs/by-name/fc/fcitx5-tokyonight/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "fcitx5-tokyonight";
-  version = "0-unstable-2024-01-28";
+  version = "0-unstable-2023-12-17";
 
   src = fetchFromGitHub {
     owner = "ch4xer";
