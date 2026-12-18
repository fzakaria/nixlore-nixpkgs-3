From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mobile-broadband-provider-info: use more specific license
Date: Fri, 18 Dec 2026 21:10:05 +0000
Message-ID: <604405.patch.f574a288da13@nixpkgs.nixlore.dev>
In-Reply-To: <604405@nixpkgs.nixlore.dev>
References: <604405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604405/commits/f574a288da138c607c17f2636f012b267db64c60
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/20240407/COPYING?ref_type=tags
---
 pkgs/by-name/mo/mobile-broadband-provider-info/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index 20058aa6a22d..4333b9830655 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     description = "Mobile broadband service provider database";
     homepage = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info";
     changelog = "https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/${version}/NEWS?ref_type=tags";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.cc-pddc;
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
