From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.14.0-unstable-2026-12-03 -> 0.14.0-unstable-2026-12-26
Date: Thu, 17 Dec 2026 02:46:41 +0000
Message-ID: <603489.patch.016a0fd3b28b@nixpkgs.nixlore.dev>
In-Reply-To: <603489@nixpkgs.nixlore.dev>
References: <603489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603489/commits/016a0fd3b28b430c4356793e8f9ae808cc2d453d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
index 79fefd9c2489..7f70fd3b0dbf 100644
--- a/pkgs/by-name/kl/klipper/package.nix
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.14.0-unstable-2026-12-03";
+  version = "0.14.0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "Klipper3d";
     repo = "klipper";
-    rev = "f7e0207c4e82c1961476874aad070b1dfc76667e";
-    sha256 = "sha256-474thUMn6LjidFXnvFPASnFu1np3IjZP5gydkdNLHDk=";
+    rev = "57330fa0a5b9e7d8ea73984a616f0a9f91470476";
+    sha256 = "sha256-B/JwgO1AQKVyXP/ttO2+ptNU0cCyUvckbH2Ba66xxr8=";
   };
 
   sourceRoot = "${src.name}/klippy";
