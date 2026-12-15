From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bftools: fix java pkg hash
Date: Tue, 15 Dec 2026 15:20:18 +0000
Message-ID: <602810.patch.0373a66b905d@nixpkgs.nixlore.dev>
In-Reply-To: <602810@nixpkgs.nixlore.dev>
References: <602810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602810/commits/0373a66b905db3725c4a59c11f45f5f71fcc644f
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
