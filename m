From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.38.0 -> 2.43.1
Date: Mon, 14 Dec 2026 16:18:03 +0000
Message-ID: <602374.patch.321657dbb23d@nixpkgs.nixlore.dev>
In-Reply-To: <602374@nixpkgs.nixlore.dev>
References: <602374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602374/commits/321657dbb23d88ded110d32fa0ea2cdc325f564e
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index b699fbf6fb4b..761475abfbb7 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
+      hash = "sha256-Ku1ZvFvoxQ32s7dQC6ebhz3M132AhgbofOVPGXHM5Eo=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
+      hash = "sha256-eKc2d2F0IJxHzAALUk4K32m/PrV3F4YwpYrc/BcL0xE=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
+      hash = "sha256-GwtFKR9wz7gn5NJEfsiLRNScUqng4gr5UI6i7aMp52U=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.38.0";
+  version = "2.43.1";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "4725664708952064";
+    buildId = "4643048328658944";
     updateScript = ./update.sh;
   };
 
