From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] libretro.amiberry: 8.6.1 -> 8.6.2
Date: Sat, 02 Jan 2027 05:24:53 +0000
Message-ID: <610441.patch.38333da840b4@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/38333da840b47efdbf61f7fc838bd48e165f4eee
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/amiberry.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/amiberry.nix b/pkgs/by-name/li/libretroPackages/cores/amiberry.nix
index b27622b25bd1..d2bf684c34fa 100644
--- a/pkgs/by-name/li/libretroPackages/cores/amiberry.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/amiberry.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore (finalAttrs: {
   core = "amiberry";
-  version = "8.6.1";
+  version = "8.6.2";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SMfCwyssdRbuVqsm+nrNMup9YgJ+fmCKLAUxhwF+tzA=";
+    hash = "sha256-tLFxyFcbFya1/aHd/KkL9Rf5g2seZ1TlZ6YKm7Fo/cE=";
     fetchSubmodules = true;
   };
 
