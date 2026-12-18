From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artalk: 2.10.1-unstable-2026-12-07 -> 2.10.1
Date: Fri, 18 Dec 2026 09:04:24 +0000
Message-ID: <604112.patch.2e196a3374db@nixpkgs.nixlore.dev>
In-Reply-To: <604112@nixpkgs.nixlore.dev>
References: <604112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604112/commits/2e196a3374dbe83b3eb87585b8db6066de05d278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 7489ec96e4b1..f0238a8a1b3c 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "artalk";
-  version = "2.10.1-unstable-2026-12-07";
+  version = "2.10.1";
 
   __structuredAttrs = true;
 
