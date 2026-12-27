From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vice: 3.10 -> 3.11
Date: Sun, 27 Dec 2026 13:12:15 +0000
Message-ID: <608042.patch.a11141ead36f@nixpkgs.nixlore.dev>
In-Reply-To: <608042@nixpkgs.nixlore.dev>
References: <608042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608042/commits/a11141ead36fecfbd90242450b172fa57b7efd81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vice/package.nix b/pkgs/by-name/vi/vice/package.nix
index 0c33d3c89667..4c31f3938f2b 100644
--- a/pkgs/by-name/vi/vice/package.nix
+++ b/pkgs/by-name/vi/vice/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vice";
-  version = "3.10";
+  version = "3.11";
 
   src = fetchurl {
     url = "mirror://sourceforge/vice-emu/vice-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-jlusGMvLnxkjgK0++IH4eQ9bdcQdez2mXYMZhdhk1tE=";
+    sha256 = "sha256-4aAedLJ35lGxihWlHZqcY1vJds52zmeMoACaFzklDJY=";
   };
 
   strictDeps = true;
