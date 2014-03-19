From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] systemd: Add slices target
Date: Wed, 19 Mar 2014 09:47:32 +0000
Message-ID: <1985.patch.25a7350daf86@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985/commits/25a7350daf8667393efc6e4691ca8efd0fa83e7c
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index f30e9677b4fe..0b5b4b88c811 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -29,6 +29,7 @@ let
       "basic.target"
       "sysinit.target"
       "sockets.target"
+      "slices.target"
       "graphical.target"
       "multi-user.target"
       "getty.target"
