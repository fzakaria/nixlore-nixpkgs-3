From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pairdrop: 1.11.3 -> 1.11.5
Date: Wed, 23 Dec 2026 01:34:07 +0000
Message-ID: <606236.patch.755db46a1d9c@nixpkgs.nixlore.dev>
In-Reply-To: <606236@nixpkgs.nixlore.dev>
References: <606236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606236/commits/755db46a1d9cb5b0b6799a91522fc92ee7617a49
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/schlagmichdoch/PairDrop/releases/tag/v1.11.5
---
 pkgs/by-name/pa/pairdrop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index 4b189fa3aeb4..35409fd155f1 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "pairdrop";
-  version = "1.11.3";
+  version = "1.11.5";
 
   src = fetchFromGitHub {
     owner = "schlagmichdoch";
     repo = "PairDrop";
     rev = "v${version}";
-    hash = "sha256-U8Bc1rTw7sBZvnvfUhDr60ZmfdBiDQhhzrTTZo6XLqU=";
+    hash = "sha256-fOqzeIVqzViia15n3FGNg7kanAl2RhsJfPJmSHPbbIU=";
   };
 
-  npmDepsHash = "sha256-3tjTU0MqxC0wMHoavbOckoF432LSvMhQI92oXszfu0Y=";
+  npmDepsHash = "sha256-UlWvHFnBc8z3Xft2GzWZ5XBb/Eo32WB2IYf8UW0BehI=";
 
   dontNpmBuild = true;
 
