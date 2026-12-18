From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-mit: 6.6.2 -> 6.6.3
Date: Fri, 18 Dec 2026 04:41:39 +0000
Message-ID: <604062.patch.3fb033dc80b6@nixpkgs.nixlore.dev>
In-Reply-To: <604062@nixpkgs.nixlore.dev>
References: <604062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604062/commits/3fb033dc80b6410856550dd8fb096a6f60fafcd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-mit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-mit/package.nix b/pkgs/by-name/gi/git-mit/package.nix
index 351e28163050..b2cd56168027 100644
--- a/pkgs/by-name/gi/git-mit/package.nix
+++ b/pkgs/by-name/gi/git-mit/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "6.6.2";
+  version = "6.6.3";
 in
 rustPlatform.buildRustPackage {
   pname = "git-mit";
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "PurpleBooth";
     repo = "git-mit";
     tag = "v${version}";
-    hash = "sha256-EmHKYZIZO3nK5eS1eDzaWpDTC8akmJDpqDjazrlVJWA=";
+    hash = "sha256-VZDhHMtGFIxCFK7KHFvbwXBMTA+5+5r6NuJmYCtccOE=";
   };
 
-  cargoHash = "sha256-juAVWK6O33YLNap0FYjZRTv5BJJ0mPOVlQMTVEC3elI=";
+  cargoHash = "sha256-oPYIOcBal7exBdT1+z3JqywwCp00dY62YSzsnnPn/PE=";
 
   nativeBuildInputs = [ pkg-config ];
 
