From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: 0.18.0 -> 0.18.1
Date: Wed, 16 Dec 2026 21:22:00 +0000
Message-ID: <603411.patch.efce80542be1@nixpkgs.nixlore.dev>
In-Reply-To: <603411@nixpkgs.nixlore.dev>
References: <603411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603411/commits/efce80542be1f7419a55f35fc4cccb609ab49e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
index e1daf3adb391..6fa80cb5ff28 100644
--- a/pkgs/by-name/cu/cue/package.nix
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cue";
-  version = "0.18.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "cue-lang";
     repo = "cue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PRnJ3xNrS7Pn1RmqgHFcQK1CVwrlAbdNCaUik5Vc53c=";
+    hash = "sha256-tkWpGW42z0nsKliQUY+EqET6yiLVBmvnprnaB8GwLp4=";
   };
 
-  vendorHash = "sha256-r64zVsr0dokz5O48KJFubL3MA5xWSeMUH6FpNrPRrUI=";
+  vendorHash = "sha256-egPfDCqKG6cru62U49GEbX8buWAJ4DJmPd+PFAanZ20=";
 
   subPackages = [ "cmd/*" ];
 
