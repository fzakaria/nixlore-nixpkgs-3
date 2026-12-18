From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] materia-theme-transparent: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:21 +0000
Message-ID: <604439.patch.20582bbee2cb@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/20582bbee2cb2b8a804e53ccc0bfe131eab5c6cb
X-GitHub-Login: Merded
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
