From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnow: 3.9.10 -> 3.9.11
Date: Sat, 19 Dec 2026 01:55:35 +0000
Message-ID: <604475.patch.8b7b390310bf@nixpkgs.nixlore.dev>
In-Reply-To: <604475@nixpkgs.nixlore.dev>
References: <604475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604475/commits/8b7b390310bf5fce28f29285f6e1fce7bbc03c84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsnow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index ca468160b865..08a4b4a8bc34 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -15,11 +15,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsnow";
-  version = "3.9.10";
+  version = "3.9.11";
 
   src = fetchurl {
     url = "https://ratrabbit.nl/downloads/xsnow/xsnow-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-f8X21xtdN6qbiDAeZJzNW73yJrQi/6dkHz4vbInwCiE=";
+    sha256 = "sha256-TGVvIWM84By4UDq2EeBd5BqxskyWb8tD0Euhg/LF+bs=";
   };
 
   nativeBuildInputs = [
