From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.5.0 -> 2.5.1
Date: Thu, 17 Dec 2026 07:26:05 +0000
Message-ID: <603537.patch.435f66f1d53a@nixpkgs.nixlore.dev>
In-Reply-To: <603537@nixpkgs.nixlore.dev>
References: <603537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603537/commits/435f66f1d53a79d9916952eee4afb49f99bada93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 87c7dbfc0622..c8e1153b77fa 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.5.0";
+  version = "2.5.1";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YLsak94foZzeaSNvaCo/I9lnlxtqeyOGV65BMYhiCVk=";
+    hash = "sha256-OUihmDmiZMfPRw4jn69jSKHJYVvMry6BDeMumEm/4g0=";
   };
 
-  cargoHash = "sha256-wMABNVIzyMgx1hhpiPd2dRTI8G8xWeIzwjli28DFFq0=";
+  cargoHash = "sha256-LR6eNnBXZhC9mURqR+2fLNfyK7EvkrdP/+eB8JxFrrA=";
 
   nativeBuildInputs = [ pkg-config ];
 
