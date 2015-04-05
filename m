From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nilfs-utils: package hash changed, probably related to: https://github.com/nilfs-dev/nilfs-utils/commit/10528d9d21579eb68dc671b408c9a4c7380a329d
Date: Sun, 05 Apr 2015 16:06:03 +0000
Message-ID: <7184.patch.9e7d4d881e89@nixpkgs.nixlore.dev>
In-Reply-To: <7184@nixpkgs.nixlore.dev>
References: <7184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7184/commits/9e7d4d881e8912d71817d07748bb6e6a6f872956
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/nilfs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/nilfs-utils/default.nix b/pkgs/tools/filesystems/nilfs-utils/default.nix
index ebec72c6d0aa..bf108ad42abb 100644
--- a/pkgs/tools/filesystems/nilfs-utils/default.nix
+++ b/pkgs/tools/filesystems/nilfs-utils/default.nix
@@ -3,7 +3,7 @@ let
   sourceInfo = rec {
     version = "2.2.3";
     url = "http://nilfs.sourceforge.net/download/nilfs-utils-${version}.tar.bz2";
-    sha256 = "17s7d2rdb6fwrfvpif573c8n0i4f21m09pzqdsc0kyy1qqdgnc1v";
+    sha256 = "1sv0p5d9ivik7lhrdynf6brma66llcvn11zhzasws12n4sfk6k6q";
     baseName = "nilfs-utils";
     name = "${baseName}-${version}";
   };
