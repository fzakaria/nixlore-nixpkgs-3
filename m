From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.8 -> 7.3.9
Date: Mon, 14 Dec 2026 21:20:00 +0000
Message-ID: <602495.patch.02ea323f3d1e@nixpkgs.nixlore.dev>
In-Reply-To: <602495@nixpkgs.nixlore.dev>
References: <602495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602495/commits/02ea323f3d1e568e480bcc140ae02529723d2edd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ac8b5437af522f49f505842ae8a5c2dfa20f59b)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index a95624287493..aeb8d74466e3 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.3.8";
+    version = "7.3.9";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "1b3in4rjzdm5ird9vf015j8y6lxqf1mja6mdsmnkq27jmks1ayqz";
+      sha256 = "11lk951yzbmk7lgsbgdyvr98aa1710j17pr3k2j7av6hvirsjvkc";
     };
 
     # This is based on the following source:
