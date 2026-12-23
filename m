From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: 0.6.0-unstable-2026-11-20 -> 0.6.0-unstable-2026-12-22
Date: Wed, 23 Dec 2026 12:32:18 +0000
Message-ID: <606391.patch.a7765a370a05@nixpkgs.nixlore.dev>
In-Reply-To: <606391@nixpkgs.nixlore.dev>
References: <606391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606391/commits/a7765a370a0583d458b03b27f628a8369a875a61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index c0a91ffa0c13..d705aa3abdd6 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  version = "0.6.0-unstable-2026-11-20";
+  version = "0.6.0-unstable-2026-12-22";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "molybdenumsoftware";
     repo = "statix";
-    rev = "c31c2cb294a60de6eeb6ef6e15c814b0960b06cd";
-    hash = "sha256-Hy9iwiAPmIbuCOY6CwgOPIeFpyQGw35ky3IMF79UqEU=";
+    rev = "76ab2af3b8d8a0a3d75f08935c8e6aaa88f7f1c8";
+    hash = "sha256-UH8JPeHWJGfwxMr+XnBQUqQKU3/wpczsSBNVSViWLqo=";
   };
 
-  cargoHash = "sha256-VkxBhBv0GtRZ3YMctYBQ3194+HXukfdRv9bEqdvsFz8=";
+  cargoHash = "sha256-Ct2seWHe9lbAqXDKGFQQuutryH4tRhQUxsuIzzN3j3E=";
 
   nativeCheckInputs = [ gitMinimal ];
 
