From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 15:37:39 +0000
Message-ID: <604708.patch.9d28e26c9a68@nixpkgs.nixlore.dev>
In-Reply-To: <604708@nixpkgs.nixlore.dev>
References: <604708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604708/commits/9d28e26c9a687c9c333bb809125a51d5a257e474
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 0049edb29e41..cf5e3289d45f 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.3.9";
+    version = "7.3.10";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "11lk951yzbmk7lgsbgdyvr98aa1710j17pr3k2j7av6hvirsjvkc";
+      sha256 = "0i85pm2w287d2l2bgl92jqxyp1g905gr0x1jz1pbvcxc57q77b6f";
     };
 
     # This is based on the following source:
