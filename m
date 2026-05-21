From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] material-cursors: fix version date
Date: Thu, 21 May 2026 14:28:04 +0000
Message-ID: <522675.patch.c74159608cbb@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/c74159608cbbb01c8d97dd9afac956da1ce0298b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/varlesh/material-cursors/commit/2a5f302fefe04678c421473bed636b4d87774b4a was made at 2022-08-17
---
 pkgs/by-name/ma/material-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/material-cursors/package.nix b/pkgs/by-name/ma/material-cursors/package.nix
index eba08e2b51b8..20aba28715ae 100644
--- a/pkgs/by-name/ma/material-cursors/package.nix
+++ b/pkgs/by-name/ma/material-cursors/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "material-cursors";
-  version = "0-unstable-2023-11-30";
+  version = "0-unstable-2022-08-17";
 
   src = fetchFromGitHub {
     owner = "varlesh";
