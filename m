From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] icomoon-feather: fix version date
Date: Thu, 21 May 2026 14:28:43 +0000
Message-ID: <522675.patch.569687797b3f@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/569687797b3fceede63e1dcc1ee91a5b8c546ae2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/adi1090x/polybar-themes/commit/adb6a4546a8351a469fa779df173e46b69aa1ac3 was made at 2024-03-20
---
 pkgs/by-name/ic/icomoon-feather/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icomoon-feather/package.nix b/pkgs/by-name/ic/icomoon-feather/package.nix
index a55250805bda..90016d095ac3 100644
--- a/pkgs/by-name/ic/icomoon-feather/package.nix
+++ b/pkgs/by-name/ic/icomoon-feather/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "icomoon-feather";
-  version = "0-unstable-2024-05-11";
+  version = "0-unstable-2024-03-20";
 
   src = fetchFromGitHub {
     owner = "adi1090x";
