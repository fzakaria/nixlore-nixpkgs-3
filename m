From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasks: 0.4.3 -> 0.4.4
Date: Thu, 24 Dec 2026 07:53:22 +0000
Message-ID: <606809.patch.7a1cd0184d27@nixpkgs.nixlore.dev>
In-Reply-To: <606809@nixpkgs.nixlore.dev>
References: <606809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606809/commits/7a1cd0184d27b210f12c2368e7f608feaa3e59ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tasks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index b625785d9dad..2ac3cefc0916 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tasks";
-  version = "0.4.3";
+  version = "0.4.4";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cosmic-utils";
     repo = "cosmic-ext-tasks";
     tag = finalAttrs.version;
-    hash = "sha256-oveTKgALyB/igXnw3REA1BmRq5K6pF5nh5v2Gb+oNj8=";
+    hash = "sha256-31LV0IUOBnf45QgjToqrlEw874jJvteEpRrGbOJmcvk=";
   };
 
-  cargoHash = "sha256-1ticLNUHsr+AvnT6AfO+uCDQNAxHB/ifL8C2/E+9wGA=";
+  cargoHash = "sha256-9eNEHSQw0Tf7+MmxrVMayRHUSpsnyZ0HPXW9KLFbpf8=";
 
   nativeBuildInputs = [
     libcosmicAppHook
