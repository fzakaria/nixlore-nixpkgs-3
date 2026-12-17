From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bftools: fix java pkg hash
Date: Thu, 17 Dec 2026 08:16:45 +0000
Message-ID: <603569.patch.0373a66b905d@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/0373a66b905db3725c4a59c11f45f5f71fcc644f
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081645.NVMr__vUFDNBCwfjt1M-HpgJeTCIuAvqYoj5Iyjp06I@z>

---
 pkgs/by-name/bf/bftools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bf/bftools/package.nix b/pkgs/by-name/bf/bftools/package.nix
index cb6aaaca3e2d..d95b8f6b6837 100644
--- a/pkgs/by-name/bf/bftools/package.nix
+++ b/pkgs/by-name/bf/bftools/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "http://downloads.openmicroscopy.org/bio-formats/${finalAttrs.version}/artifacts/bftools.zip";
-    hash = "sha256-B6O7HT3oTaOnCWVaEAjLLZsZvsxbrUrkESYzrsk4BHg=";
+    hash = "sha256-5nFAUp9DYauYLHmVVcJ11b1wK6NumA2G4qjVMxDJSw0=";
   };
 
   installPhase = ''
