From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.8 -> 1.4.9
Date: Tue, 22 Dec 2026 14:53:39 +0000
Message-ID: <605998.patch.03464a006bc8@nixpkgs.nixlore.dev>
In-Reply-To: <605998@nixpkgs.nixlore.dev>
References: <605998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605998/commits/03464a006bc812fc652b1d97897732c0670d0cfb
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yuzeguitarist/Deck/compare/v1.4.8...v1.4.9

Changelog: https://github.com/yuzeguitarist/Deck/releases/tag/v1.4.9
---
 pkgs/by-name/de/deck-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index 524a73b9c89e..66ec0b5a090c 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.8";
+  version = "1.4.9";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-WD8kiFPw48lALybw7VJreqF9D2AE33yi7W+SPXm/DLo=";
+    hash = "sha256-WIClGGUtdQtXeZYsyfeBfp1ARGipjrhh0iotAiBjp6Q=";
   };
 
   nativeBuildInputs = [ undmg ];
