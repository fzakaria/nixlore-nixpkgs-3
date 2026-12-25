From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/37] orioledb: add meta.homepage
Date: Fri, 25 Dec 2026 15:54:54 +0000
Message-ID: <607269.patch.f86791b4e802@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/f86791b4e80276665d8d81e2988481e760b093ce
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orioledb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/orioledb/package.nix b/pkgs/by-name/or/orioledb/package.nix
index c40757b81c03..7aff715b7855 100644
--- a/pkgs/by-name/or/orioledb/package.nix
+++ b/pkgs/by-name/or/orioledb/package.nix
@@ -40,6 +40,7 @@ let
           broken
           ;
         description = "Cloud-native storage engine for PostgreSQL";
+        homepage = "https://www.orioledb.com";
         maintainers = [
           lib.maintainers.wolfgangwalther
         ];
