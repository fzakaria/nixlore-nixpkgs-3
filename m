From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.6 -> 1.4.9
Date: Tue, 22 Dec 2026 14:40:58 +0000
Message-ID: <605997.patch.c68b8169bab8@nixpkgs.nixlore.dev>
In-Reply-To: <605997@nixpkgs.nixlore.dev>
References: <605997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605997/commits/c68b8169bab8be9a6e6df08d54f406cc7a345deb
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yuzeguitarist/Deck/compare/v1.4.6...v1.4.9

Changelog: https://github.com/yuzeguitarist/Deck/releases/tag/v1.4.9
---
 pkgs/by-name/de/deck-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index e62f35e21187..66ec0b5a090c 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.6";
+  version = "1.4.9";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-VA1MwKZVr9QRdzyzI4Sdg1b+oM1p1FDIN7f/TM2zxOc=";
+    hash = "sha256-WIClGGUtdQtXeZYsyfeBfp1ARGipjrhh0iotAiBjp6Q=";
   };
 
   nativeBuildInputs = [ undmg ];
