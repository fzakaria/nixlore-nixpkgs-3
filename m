From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rattler-build: 0.81.0 -> 0.82.0
Date: Sun, 27 Dec 2026 14:39:09 +0000
Message-ID: <608079.patch.15df50bc67db@nixpkgs.nixlore.dev>
In-Reply-To: <608079@nixpkgs.nixlore.dev>
References: <608079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608079/commits/15df50bc67db3dee641e24b19d3eede50079c099
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rattler-build/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index 78a9b3979a17..1567d60e2f9d 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rattler-build";
-  version = "0.81.0";
+  version = "0.82.0";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "prefix-dev";
     repo = "rattler-build";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6qWzXccWUikPsCDXgpjcVwSnmXS8a1dpql0QQQmM13s=";
+    hash = "sha256-iUXYNMWp9x6hwu6aNX31C72bgrpHyzUCtX5kXaJcDF0=";
   };
 
-  cargoHash = "sha256-+fWH6WokG654Moq5mt+XLaSaALCrafjiOyoVBDCCSVA=";
+  cargoHash = "sha256-xbjY1jRSAQJZhJIBxQmvb4bXqWExqv71/mj04bKJ7wM=";
 
   doCheck = false; # test requires network access
 
