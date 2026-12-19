From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 22:22:03 +0000
Message-ID: <604825.patch.8def0fb41211@nixpkgs.nixlore.dev>
In-Reply-To: <604825@nixpkgs.nixlore.dev>
References: <604825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604825/commits/8def0fb4121159421eabd8b042fe65f8ef0ac7d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d28e26c9a687c9c333bb809125a51d5a257e474)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index aeb8d74466e3..2c02d53b0f81 100644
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
