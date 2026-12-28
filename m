From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npc: 1.0.2 -> 1.0.3
Date: Mon, 28 Dec 2026 18:57:34 +0000
Message-ID: <608613.patch.dfc5bb5cc135@nixpkgs.nixlore.dev>
In-Reply-To: <608613@nixpkgs.nixlore.dev>
References: <608613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608613/commits/dfc5bb5cc13594152feb995676e49eadb44b60d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
index 7793027dab91..65be8bfc7a3d 100644
--- a/pkgs/by-name/np/npc/package.nix
+++ b/pkgs/by-name/np/npc/package.nix
@@ -10,7 +10,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npc";
-  version = "1.0.2";
+  version = "1.0.3";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V/yc0GtpLAtLflaD7MiREfmDsDEHzH7CY9cH0d1KKKs=";
+    hash = "sha256-VNIgY/amE1oaGX4I2uxDs/pOQHxoeTAQoly1WaH3kVc=";
   };
 
-  cargoHash = "sha256-AcUet69xxrm8Vnb7vex8kDeGawx6j2vTPzCv6SrsIlM=";
+  cargoHash = "sha256-ruMSnrpt3yZ7wk8cZ1kPrtIEtwKJjPsf899/x+SUic0=";
 
   nativeBuildInputs = [ pkg-config ];
 
