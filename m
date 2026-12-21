From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/90] nixos/systemd-initrd: add initrd-usr-fs.target
Date: Mon, 21 Dec 2026 11:50:33 +0000
Message-ID: <605470.patch.d08eb4bb6a0e@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/d08eb4bb6a0ea879f6100b960b5bcc58423a6a7b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index b8ba4626a292..6922035d14c6 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -71,6 +71,7 @@ let
     "initrd-root-fs.target"
     "initrd-switch-root.service"
     "initrd-switch-root.target"
+    "initrd-usr-fs.target"
     "initrd.target"
     "kexec.target"
     "kmod-static-nodes.service"
