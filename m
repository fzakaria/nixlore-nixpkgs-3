From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distribution: 3.1.4 -> 3.1.5
Date: Wed, 23 Dec 2026 08:54:21 +0000
Message-ID: <606320.patch.badfc5177745@nixpkgs.nixlore.dev>
In-Reply-To: <606320@nixpkgs.nixlore.dev>
References: <606320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606320/commits/badfc5177745cde80370dded50ee0c53cde7dffe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distribution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 7f737891ad73..dd0f1565d00c 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "distribution";
-  version = "3.1.4";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "distribution";
     repo = "distribution";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dkr8Oh0j0smR+eldNLmRv3uBIWIIYike+cEjEYyURRI=";
+    hash = "sha256-T8dvNAg/3jQOgLrwjqjO7FEtXdyg22kVHr2a7E7Q/ME=";
   };
 
   vendorHash = null;
