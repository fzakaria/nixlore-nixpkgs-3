From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] rustical: 0.20.1 -> 0.20.3
Date: Mon, 28 Dec 2026 00:54:53 +0000
Message-ID: <608285.patch.712c04029693@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/712c040296933b8fbab62aab5205b4aad0b58f8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index 6edf2040a853..3df14f508ab8 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustical";
-  version = "0.20.1";
+  version = "0.20.3";
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "lennart-k";
     repo = "rustical";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mnpaY7r6A4RAfb1jkltR4eZu7H8i03jWgLFUVzpqDvU=";
+    hash = "sha256-sAc+VOqLabr2q14smC+fRdSubt9Vvq5w/EPwHk+5k+Q=";
   };
 
-  cargoHash = "sha256-iWuICvdT2gM8xp5MH/jRDMNbge64qW8hLekR6onjh7s=";
+  cargoHash = "sha256-MF6zWrlV/KLVJZZCPu+D/fKZpFHDs0n6EBtldBPUm8c=";
 
   nativeBuildInputs = [ pkg-config ];
 
