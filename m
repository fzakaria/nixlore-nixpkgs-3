From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/57] sccache: add anish to maintainers
Date: Sat, 26 Dec 2026 21:42:41 +0000
Message-ID: <607782.patch.5393fac24d35@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/5393fac24d3556d990dc82727ed41c282e873af7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit b131b75079e1ddc8fe94f7308bf4a8e42bc80fb9)
---
 pkgs/by-name/sc/sccache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index d7e9e452c5d0..cf2757d6c589 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mozilla/sccache/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       doronbehar
+      anish
     ];
     license = lib.licenses.asl20;
   };
