From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] grpc: 1.85.1 -> 1.86.0
Date: Sat, 12 Dec 2026 15:20:10 +0000
Message-ID: <601400.patch.95be6d88a889@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/95be6d88a889cd7d66ea37b098aec6e3dbe4b5fb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152010.8hs_mWVZDmYn513cqSjRmUfCj8gv-pHAXLazJWFLvuE@z>

---
 pkgs/by-name/gr/grpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index a96e67bce6a9..368b07edd3b7 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -25,7 +25,7 @@
 # nixpkgs-update: no auto update
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc";
-  version = "1.85.1"; # N.B: if you change this, please update:
+  version = "1.86.0"; # N.B: if you change this, please update:
   # pythonPackages.grpcio
   # pythonPackages.grpcio-channelz
   # pythonPackages.grpcio-health-checking
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V9X8gjgNkSKFRMybaQTqz4fPWYnvfukqY/Tj1FPZuiw=";
+    hash = "sha256-DnixenFk88oFm5l8BfReP6tJh+2d1TRG2Hb8T6kILQU=";
     fetchSubmodules = true;
   };
 
