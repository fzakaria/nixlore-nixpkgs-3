From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ivpn: 3.16.1 -> 3.17.1
Date: Wed, 23 Dec 2026 05:41:45 +0000
Message-ID: <606283.patch.10ac3f06b0e5@nixpkgs.nixlore.dev>
In-Reply-To: <606283@nixpkgs.nixlore.dev>
References: <606283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606283/commits/10ac3f06b0e502e78e2d3cf4aa93315e7f14feeb
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivpn/desktop-app/compare/v3.16.1...v3.17.1

Changelog: https://github.com/ivpn/desktop-app/releases/tag/v3.17.1
---
 pkgs/by-name/iv/ivpn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
index 667d802bd243..292330458e29 100644
--- a/pkgs/by-name/iv/ivpn/package.nix
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn";
-  version = "3.16.1";
+  version = "3.17.1";
 
   buildInputs = [ wirelesstools ];
 
@@ -15,13 +15,13 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
+    hash = "sha256-XwSwh2sKs23PKP4FNkakS4DU5Ik3gp2rBXGgHJhqaRo=";
   };
 
   __structuredAttrs = true;
 
   modRoot = "cli";
-  vendorHash = "sha256-Q3CbeKrenZr1kGFhSrXW7dcnn3iGKWhWO2qofqAFwgk=";
+  vendorHash = "sha256-BFjnK+IDB2CR17nB+i1FieE8Klj6J9waWq6LwlyyTbQ=";
 
   proxyVendor = true; # .c file
 
