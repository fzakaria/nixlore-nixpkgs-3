From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: 20261103-150646 -> 20261202-080006
Date: Tue, 15 Dec 2026 18:16:57 +0000
Message-ID: <602894.patch.382f1d4c37c2@nixpkgs.nixlore.dev>
In-Reply-To: <602894@nixpkgs.nixlore.dev>
References: <602894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602894/commits/382f1d4c37c29d34e6a846ed28dd7104ee0a670b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7e84e8ed5cc507027c3c9ebc4dedd162a9cd199)
---
 pkgs/by-name/rp/rpiboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 6d8a7e5055a8..0af7095e7e53 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpiboot";
-  version = "20261103-150646";
+  version = "20261202-080006";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "usbboot";
     tag = finalAttrs.version;
-    hash = "sha256-9h7oqg5QHIWJfp6oUYvJ+y6yzJp+Hd7WVFGerr2a7TM=";
+    hash = "sha256-oEgXxxHpa7ujLsQH3Q3dGuEMh2V6ShLo30ltI3wBx1M=";
     fetchSubmodules = true;
   };
 
