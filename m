From: "Brancen Gregory" <brancengregory@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] arf: 0.7.2 -> 0.7.4
Date: Thu, 24 Dec 2026 09:41:47 +0000
Message-ID: <606832.patch.8c2829f995b5@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/8c2829f995b51667fb5c25aa607373c5adf32db4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094147.4NWEsYnNRYKn1kZ-wA5U2SPRi7YbNbfcQE0FFCEiKl4@z>

https://github.com/eitsupi/arf/releases/tag/v0.7.4

(cherry picked from commit ee2adb71713a4819df476d4973844cfeb11724d0)
---
 pkgs/by-name/ar/arf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index 6ca92605ce97..d78e45f621b7 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.7.2";
+  version = "0.7.4";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zrS9CabsxCBRHGW/DscM8T+0yYRcIAQDSuDc+sbxiB0=";
+    hash = "sha256-W7QJCLX3sR2/V2UdvOK7X39PXNaSMzuV5mweKY9LaoA=";
   };
 
-  cargoHash = "sha256-ZF1MbluiYu4X3q2HRCcqS40fJiJjU3nlP/EFjSVH41g=";
+  cargoHash = "sha256-Cs5n9WjAnTKS/7T1ssOe6D01fJdwdv/VbYHzJUdZtqU=";
 
   # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
   # which does not exist inside the build sandbox.
