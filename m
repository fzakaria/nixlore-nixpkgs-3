From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nettle: point attribute to nettle_4
Date: Sat, 12 Dec 2026 15:20:12 +0000
Message-ID: <601400.patch.7436810772a8@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/7436810772a8b0864f1e4dc568c1c1c2b24d06c3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152012.Eo59_ZPsH3S9qApYONOc5Q-6MRGE4gl20tB0qiH41Ls@z>

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18a47d3ae9b8..dcaef6ee0582 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5745,7 +5745,7 @@ with pkgs;
 
   nettle_3 = import ../development/libraries/nettle { inherit callPackage fetchurl; };
   nettle_4 = import ../development/libraries/nettle/4.nix { inherit callPackage fetchurl; };
-  nettle = nettle_3;
+  nettle = nettle_4;
 
   libnghttp2 = nghttp2.lib;
 
