From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bftools: 7.3.0 -> 8.5.0
Date: Thu, 17 Dec 2026 08:16:43 +0000
Message-ID: <603569.patch.1c40a3c913d5@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/1c40a3c913d5bd4ec273e556cd2ce0132354e5dd
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081643.eb5Z1U4Gi-8nf-O8lnwxbz198XJvWak17MqVh26k6Ek@z>

---
 pkgs/by-name/bf/bftools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bf/bftools/package.nix b/pkgs/by-name/bf/bftools/package.nix
index 4dabaf55a19e..67a5485652a2 100644
--- a/pkgs/by-name/bf/bftools/package.nix
+++ b/pkgs/by-name/bf/bftools/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bftools";
-  version = "7.3.0";
+  version = "8.5.0";
 
   src = fetchzip {
     url = "http://downloads.openmicroscopy.org/bio-formats/${finalAttrs.version}/artifacts/bftools.zip";
-    hash = "sha256-EQ7P07d53e6Q/9Wt2Pa1h0TfuYblOZeByGW30oE3i6M=";
+    hash = "sha256-B6O7HT3oTaOnCWVaEAjLLZsZvsxbrUrkESYzrsk4BHg=";
   };
 
   installPhase = ''
