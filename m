From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pitchfork: 2.35.0 -> 2.40.0
Date: Mon, 30 Nov 2026 23:48:13 +0000
Message-ID: <595856.patch.dc2a07de3b99@nixpkgs.nixlore.dev>
In-Reply-To: <595856@nixpkgs.nixlore.dev>
References: <595856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595856/commits/dc2a07de3b99e4b6938a87a69589c55a539c602a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index 0e8869969ac8..da82d0018830 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "pitchfork";
-    version = "2.35.0";
+    version = "2.40.0";
 
     __structuredAttrs = true;
 
@@ -60,10 +60,10 @@ rustPlatform.buildRustPackage (
       owner = "jdx";
       repo = "pitchfork";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-SH56vOVNY7So5+9D3ua4h59obm7cXtCA3FZ7vZNBXl8=";
+      hash = "sha256-BJyA9zeXZor0kHmkidJ59wKANJcNVUQZCFD46plCTgY=";
     };
 
-    cargoHash = "sha256-7qHMYaCugXLoGhv1a8TO7qjiqgW9R8Y6haRiD0WQIzg=";
+    cargoHash = "sha256-i1mC21P6hgeGrAPHRasAWi8+B2wJzjNlxtvKoH14TBA=";
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 3;
-      hash = "sha256-9BlYgqms+apXzsvHROJVoPn1Rf4cc4AS/LarLTvvRSk=";
+      hash = "sha256-SkNI/919utIv+9FanMV/xfZMjW83ao7CVhWhWEQpDoA=";
     };
 
     nativeBuildInputs = [ pkg-config ];
