From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] cups: add meta.changelog
Date: Thu, 24 Dec 2026 09:42:00 +0000
Message-ID: <606832.patch.6c664be99eef@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6c664be99eef9d031326690002be58003532f3e8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094200.26AWpA9QLX9e877VLayX-KK04IzCB5K_ke9PtyE4qTs@z>

(cherry picked from commit 65ec1abce5c2d14db8e011200b5f5f27417299c2)
---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 2a39faf06a7e..d74ce4d0eeb7 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
+    changelog = "https://github.com/OpenPrinting/cups/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = lib.platforms.unix;
