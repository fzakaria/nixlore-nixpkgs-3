From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto-rust: 0.28.3 -> 0.28.5
Date: Wed, 30 Dec 2026 04:02:36 +0000
Message-ID: <609265.patch.9b1884ed4a1b@nixpkgs.nixlore.dev>
In-Reply-To: <609265@nixpkgs.nixlore.dev>
References: <609265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609265/commits/9b1884ed4a1b4f27479960587a5df4380e3f6202
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capnproto-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/capnproto-rust/package.nix b/pkgs/by-name/ca/capnproto-rust/package.nix
index 600fca2a362c..b6e4b0147c6d 100644
--- a/pkgs/by-name/ca/capnproto-rust/package.nix
+++ b/pkgs/by-name/ca/capnproto-rust/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "capnproto-rust";
-  version = "0.28.3";
+  version = "0.28.5";
 
   src = fetchCrate {
     crateName = "capnpc";
     inherit (finalAttrs) version;
-    hash = "sha256-vFpG/jWaXIBkmTa3UMVdcgoqB+FcwGi7CBpMJaQyDdo=";
+    hash = "sha256-isz1GBmQapOFKAPIieyC9Hfmf/ktinukJn+h9EJ4/FQ=";
   };
 
-  cargoHash = "sha256-ZqaafRYXz0hAS5xEaRTRWTFfdlfkhRQcCMINBBLh+Ks=";
+  cargoHash = "sha256-GNfucMSiFgWajXjnHl7j/THV31h1ux6QdzWTIhcyfKU=";
 
   postInstall = ''
     mkdir -p $out/include/capnp
