From: "Emily Ann Ediger" <dje4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] set default to type.str
Date: Tue, 19 Jun 2018 06:15:07 +0000
Message-ID: <42211.patch.ae04fb01f886@nixpkgs.nixlore.dev>
In-Reply-To: <42211@nixpkgs.nixlore.dev>
References: <42211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211/commits/ae04fb01f8867c112fdbb7334de546875c31e117
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index ee07d8657efd..f1da2f41b5c1 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -385,7 +385,7 @@ in
       };
 
       default = mkOption {
-        default = 0;
+        default = "0";
         type = types.str;
         description = ''
           Index of the default menu item to be booted.
