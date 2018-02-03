From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fixing typo
Date: Sat, 03 Feb 2018 16:50:53 +0000
Message-ID: <34559.patch.0f1034078293@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/0f1034078293114f9875de6803581f7e0bf39fd4
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 50f90d40d960..250b0c0ba7e6 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -84,7 +84,7 @@ in
         default = false;
         description = ''
           Enabling this option will allow you to continue to use the old format for
-          encrypted datasets. With the inclusion of stabiity patches the format of
+          encrypted datasets. With the inclusion of stability patches the format of
           encrypted datasets has changed. They can still be access and mounted but
           in read-only mode mounted. It is highly recommended to convert them to
           the new format.
