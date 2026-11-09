From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.8.6 -> 0.8.10
Date: Mon, 09 Nov 2026 10:02:14 +0000
Message-ID: <585364.patch.5fdb111e3092@nixpkgs.nixlore.dev>
In-Reply-To: <585364@nixpkgs.nixlore.dev>
References: <585364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585364/commits/5fdb111e30924660190b754371fb93034e882605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index a2befc12452a..a75560b3989a 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tun2proxy";
-  version = "0.8.6";
+  version = "0.8.10";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-UeMf110Y8M4mvqtqqU4wlLUsrSN0gM6XugoXC+VCjS0=";
+    hash = "sha256-xB2xgbpjN6T9X/dydNoVD67N16aknVwyXG5XKjQUPNk=";
   };
 
-  cargoHash = "sha256-KRKNXOR0QdWNhOUQr4AVKKnbkcqfGVoad6DVECSIcCk=";
+  cargoHash = "sha256-56YAQ/AQTPHUgbrUjAeJcp8Vcmsl6tb5C9rs52IjMZ0=";
 
   env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
