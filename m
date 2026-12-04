From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86plus: 9.00 -> 9.20
Date: Fri, 04 Dec 2026 02:39:52 +0000
Message-ID: <597304.patch.cd47c8d49b26@nixpkgs.nixlore.dev>
In-Reply-To: <597304@nixpkgs.nixlore.dev>
References: <597304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597304/commits/cd47c8d49b2615b911594ba1c6a6f6bf9590f25a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtest86plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtest86plus/package.nix b/pkgs/by-name/me/memtest86plus/package.nix
index 91e9537f0ea1..b2cea330c333 100644
--- a/pkgs/by-name/me/memtest86plus/package.nix
+++ b/pkgs/by-name/me/memtest86plus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtest86+";
-  version = "9.00";
+  version = "9.20";
 
   src = fetchFromGitHub {
     owner = "memtest86plus";
     repo = "memtest86plus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+IX0QyeYwbCqy3ewMEMCFjfFA1RfEgULfr+gxSLQrFw=";
+    hash = "sha256-OcdVzn+uZhftrgukdrUhrDQH5XTDvWjmMzQz4baP97s=";
   };
 
   # Binaries are booted directly by BIOS/UEFI or bootloader
