From: "rozodru" <rozodru@andmc.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-desktop: add rozodru to maintainers
Date: Sat, 26 Dec 2026 15:27:15 +0000
Message-ID: <607675.patch.f65c0197b1f3@nixpkgs.nixlore.dev>
In-Reply-To: <607675@nixpkgs.nixlore.dev>
References: <607675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607675/commits/f65c0197b1f304fb1e891c96d0a62e8bcb5858b9
X-GitHub-Login: rozoandmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index ddb4235319b6..9923f0bc34fa 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       huantian
       anish
+      rozodru
     ];
     platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
