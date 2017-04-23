From: "evujumenuk" <evujumenuk@mailinator.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: Bump incompatibleKernelVersion to "4.11"
Date: Sun, 23 Apr 2017 14:09:45 +0000
Message-ID: <25150.patch.aef776836da2@nixpkgs.nixlore.dev>
In-Reply-To: <25150@nixpkgs.nixlore.dev>
References: <25150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25150/commits/aef776836da2205d4b4f1cae99c5f7a72d6b114f
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zfsonlinux/zfs/releases/tag/zfs-0.6.5.9 attests compatibility with kernel versions up to 4.10.x.
---
 pkgs/os-specific/linux/zfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 602031bab732..5c178f47b506 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -123,7 +123,7 @@ in
     # to be adapted
     zfsStable = common {
       # comment/uncomment if breaking kernel versions are known
-      incompatibleKernelVersion = "4.10";
+      incompatibleKernelVersion = "4.11";
 
       version = "0.6.5.9";
 
