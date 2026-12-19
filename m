From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0.1.6-unstable-2026-11-25 -> 0.1.6-unstable-2026-12-04
Date: Sat, 19 Dec 2026 21:49:36 +0000
Message-ID: <604815.patch.a390101ceca2@nixpkgs.nixlore.dev>
In-Reply-To: <604815@nixpkgs.nixlore.dev>
References: <604815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604815/commits/a390101ceca2c2d80245371ca9004accc45b23f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219214936.mtFZEcxLrid3Ix3ZxibBlXRg5W5NC4BG0JkjF4UCyQ4@z>

---
 pkgs/by-name/nu/nufmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index bd7174e83624..9171ecc4f318 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,13 +7,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0.1.6-unstable-2026-11-25";
+  version = "0.1.6-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "330ff3cf2a052036028080d60ed96ea12a13c046";
-    hash = "sha256-ScAWEUe773Sb8aftDgBmyE1zHZlE8l7OQ40ancTE5rg=";
+    rev = "0173b4d407f7641650f9c2b4e2e73578049ed182";
+    hash = "sha256-sJHmeuuoLVn3e/gVH5YYoNJz1g8/bjhebExrScdptbY=";
   };
 
   nativeBuildInputs = [
