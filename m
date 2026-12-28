From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-update: 22.1.7 -> 22.1.8
Date: Mon, 28 Dec 2026 07:58:28 +0000
Message-ID: <608382.patch.117c1516add3@nixpkgs.nixlore.dev>
In-Reply-To: <608382@nixpkgs.nixlore.dev>
References: <608382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608382/commits/117c1516add368db242728d33b40b692161ef131
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 3683b7e3110c..ccfa7317d6e5 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -16,14 +16,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-update";
-  version = "22.1.7";
+  version = "22.1.8";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-lrdVdNo8rvQuVc4TN0UWi3ViZSO0V9Za0dC0vdZmxHY=";
+    hash = "sha256-K/w8icWUki8fSyNRktCuJF6jhGNhoDh3DXGwVzDYlv0=";
   };
 
-  cargoHash = "sha256-PDNIWLc2c6tdlKYIcqEalIxIq14DkMJ8iw9rt38LBvU=";
+  cargoHash = "sha256-yEYVV+RyHi5LTXtJVdi9zPjueA29tOZ9QXW2Klcp1Cs=";
 
   nativeBuildInputs = [
     cmake
