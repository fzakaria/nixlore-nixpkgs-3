From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-hack: 0.6.47 -> 0.6.48
Date: Tue, 15 Dec 2026 18:16:24 +0000
Message-ID: <602893.patch.c1c0661d6e6e@nixpkgs.nixlore.dev>
In-Reply-To: <602893@nixpkgs.nixlore.dev>
References: <602893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602893/commits/c1c0661d6e6e7502149a518aa2be06de1a5fe56b
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/taiki-e/cargo-hack/releases/tag/v0.6.48
---
 pkgs/by-name/ca/cargo-hack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-hack/package.nix b/pkgs/by-name/ca/cargo-hack/package.nix
index 20148aeba410..f1c02dcab060 100644
--- a/pkgs/by-name/ca/cargo-hack/package.nix
+++ b/pkgs/by-name/ca/cargo-hack/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-hack";
-  version = "0.6.47";
+  version = "0.6.48";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-iKFGQ7A1JJMQojdRslzjHNKl2v2QVw3RnWoWsYYckJo=";
+    hash = "sha256-lrcnpSyXyfWpU6uvpGReoQXolXFzzxU3Vy5BVOS/ZtI=";
   };
 
-  cargoHash = "sha256-TCyHpRIvi8CUPra+l6YRJb4vrrm6y92zaUssPj+wwpw=";
+  cargoHash = "sha256-io4NJ7QA1p99hrkNvboSAvr1rdPKSUJpv0//gSbQedE=";
 
   # some necessary files are absent in the crate version
   doCheck = false;
