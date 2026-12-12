From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] pihole-ftl: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:57 +0000
Message-ID: <601400.patch.f0338a560ff0@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/f0338a560ff0040244af3fda1e6ddb3602c35c3a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151957.LaHY8XgdSHCz5uvnCDBVp2Ch1oTEBwVPGZJJmNimEzM@z>

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index d3b0fc79db1c..6f5dea48ef36 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -7,7 +7,7 @@
   libunistring,
   mbedtls_4,
   ncurses,
-  nettle,
+  nettle_4,
   nix-update-script,
   nixosTests,
   readline,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunistring
     mbedtls_4
     ncurses
-    nettle
+    nettle_4
     readline
   ];
 
