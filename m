From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] catppuccin-papirus-folders: fix version date
Date: Thu, 21 May 2026 14:28:39 +0000
Message-ID: <522675.patch.5dba0ea021aa@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/5dba0ea021aadc52cebb115618f0696ad0e10806
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/catppuccin/papirus-folders/commit/f83671d17ea67e335b34f8028a7e6d78bca735d7 was made at 2024-06-08
---
 pkgs/by-name/ca/catppuccin-papirus-folders/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
index 6292184270fe..7a4cd7ddb38c 100644
--- a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
+++ b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
@@ -50,7 +50,7 @@ lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ] lib.checkL
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2024-08-06";
+    version = "0-unstable-2024-06-08";
 
     src = fetchFromGitHub {
       owner = "catppuccin";
