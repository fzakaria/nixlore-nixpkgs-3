From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shattered-pixel-dungeon: 4.0.3 -> 4.0.4
Date: Thu, 17 Dec 2026 08:51:21 +0000
Message-ID: <603592.patch.6129ddad57a3@nixpkgs.nixlore.dev>
In-Reply-To: <603592@nixpkgs.nixlore.dev>
References: <603592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603592/commits/6129ddad57a37e844723919b8185230f75bac0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shattered-pixel-dungeon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
index 3f96d219c94c..73575cbcbf7a 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
@@ -6,13 +6,13 @@
 
 callPackage ./generic.nix rec {
   pname = "shattered-pixel-dungeon";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "00-Evan";
     repo = "shattered-pixel-dungeon";
     tag = "v${version}";
-    hash = "sha256-KhLlXuS2NSNB5sZYbmLJ3LHVdAnpHysXxsSPOwf9KGw=";
+    hash = "sha256-jLQsSpngRQ+B8i3IQEo9seTT6UKgCjScogGkrbK2UWA=";
   };
 
   patches = [ ];
