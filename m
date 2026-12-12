From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] sequoia-sop: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:30 +0000
Message-ID: <601400.patch.038bb0355881@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/038bb03558813bc34b89c4e61d4e556c3d877cac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151930.4Pr6MxqdfoQt0aK5Uy240EllJNtPDxFcaP8zIz-bSIw@z>

---
 pkgs/by-name/se/sequoia-sop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
index bdb7e6792d9e..326f02e4990d 100644
--- a/pkgs/by-name/se/sequoia-sop/package.nix
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle,
+  nettle_3,
   nix-update-script,
   installShellFiles,
   rustPlatform,
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle
+    nettle_3
     sqlite
   ];
 
