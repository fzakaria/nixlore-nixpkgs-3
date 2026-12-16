From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freetype: adopt by freedesktop team
Date: Wed, 16 Dec 2026 02:07:04 +0000
Message-ID: <603032.patch.db4100dc7669@nixpkgs.nixlore.dev>
In-Reply-To: <603032@nixpkgs.nixlore.dev>
References: <603032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603032/commits/db4100dc7669466306be0bd30a8113fb76d028c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11fe1f9a267c40b47bf0296bb088c44e7708ff86)
---
 pkgs/by-name/fr/freetype/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 465747ed9632..21be8cfb8625 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -148,5 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     pkgConfigModules = [ "freetype2" ];
     maintainers = [ ];
+    teams = [ lib.teams.freedesktop ];
   };
 })
