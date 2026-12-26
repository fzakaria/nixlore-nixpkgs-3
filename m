From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsort: 0.8.1 -> 0.9.1
Date: Sat, 26 Dec 2026 11:13:07 +0000
Message-ID: <607600.patch.04b9bb7e394c@nixpkgs.nixlore.dev>
In-Reply-To: <607600@nixpkgs.nixlore.dev>
References: <607600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607600/commits/04b9bb7e394cb32fe31579f56ef14bdd7cf96b97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226111307.GLSx4DDNdyg_InkQlm4U1EFeUO79Xm5RdLEfUk77nCI@z>

---
 pkgs/by-name/tf/tfsort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
index 7c2ba548dd94..6f953fd00dbe 100644
--- a/pkgs/by-name/tf/tfsort/package.nix
+++ b/pkgs/by-name/tf/tfsort/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfsort";
-  version = "0.8.1";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "AlexNabokikh";
     repo = "tfsort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-un5OMk4xrKVLRrdxzKU8Cmeb+l1RtyjNzmbXbDd0Ico=";
+    hash = "sha256-I1O+6W2FhcVbKPt7d6FR/YTFmftFTaM+rMCflFD+XXM=";
   };
 
-  vendorHash = "sha256-nDKPO7Fnip74SHbki02BOsbv9L5UwWakTdRhLwXZ5Cw=";
+  vendorHash = "sha256-Nu+JOUF2PhdEIUbpLGMeUnbd2EI6zhietLvfHj7w4sw=";
 
   ldflags = [
     "-s"
