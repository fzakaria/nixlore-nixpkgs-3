From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] materia-theme-transparent: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:15 +0000
Message-ID: <607829.patch.59f9e9ab7912@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/59f9e9ab791280c2581afb8bbb63ba68e721ff96
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materia-theme-transparent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
index 18dc12124421..f8cebc2f6e18 100644
--- a/pkgs/by-name/ma/materia-theme-transparent/package.nix
+++ b/pkgs/by-name/ma/materia-theme-transparent/package.nix
@@ -7,7 +7,7 @@
 }:
 materia-theme.overrideAttrs (old: {
   pname = "materia-theme-transparent";
-  version = "20210322-unstable-2021-05-10";
+  version = "0-unstable-2021-05-10";
 
   src = fetchFromGitHub {
     owner = "ckissane";
