From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.10 -> 7.3.11
Date: Wed, 23 Dec 2026 21:12:45 +0000
Message-ID: <606636.patch.fd30db8c5176@nixpkgs.nixlore.dev>
In-Reply-To: <606636@nixpkgs.nixlore.dev>
References: <606636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606636/commits/fd30db8c51761434cb6f9384fdeb54d57d047f3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45eda1497e375fc65960eb1da8a14db1ae01f8f5)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 2c02d53b0f81..fd5f7803f0c9 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.3.10";
+    version = "7.3.11";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "0i85pm2w287d2l2bgl92jqxyp1g905gr0x1jz1pbvcxc57q77b6f";
+      sha256 = "1w4r18lssd64k681jzljpmhc1fddy0jnz3fa6bihqpdm1g3108y6";
     };
 
     # This is based on the following source:
