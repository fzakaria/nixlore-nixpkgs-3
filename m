From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ss14-launcher: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:58 +0000
Message-ID: <606757.patch.42c3ffdf84be@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/42c3ffdf84be73c1c788710cbc77bc1e2c80cd58
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ss14-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index 5766d8c31167..2487dfbf6abd 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -34,7 +34,7 @@
   soundfont-fluid,
 
   # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
-  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
+  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2",
 }:
 let
   version = "0.41.1";
