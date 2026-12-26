From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sable-next-unwrapped: add bartoostveen as a maintainer
Date: Sat, 26 Dec 2026 17:57:00 +0000
Message-ID: <607711.patch.55448c744df1@nixpkgs.nixlore.dev>
In-Reply-To: <607711@nixpkgs.nixlore.dev>
References: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711/commits/55448c744df16d089b1302c3e2c8a5d2be7e3a5d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sable-next-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
index 9abda16ba3c4..4ce4bdf1b40c 100644
--- a/pkgs/by-name/sa/sable-next-unwrapped/package.nix
+++ b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
+      bartoostveen
       fugi
       lashakamadadze
     ];
