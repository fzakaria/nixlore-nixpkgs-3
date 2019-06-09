From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/tests/os-prober.nix: fix typo
Date: Sun, 09 Jun 2019 18:30:27 +0000
Message-ID: <62904.patch.d1ac443ccaf2@nixpkgs.nixlore.dev>
In-Reply-To: <62904@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904/commits/d1ac443ccaf2d5ee9bd4bc0a7155290bd8bba99f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Léo Gaspard <github@leo.gaspard.ninja>
---
 nixos/tests/os-prober.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index eb62dd763122..a386a5d43bc6 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -34,7 +34,7 @@ let
     '';
   };
 
-  # options to add the disk to the test vim
+  # options to add the disk to the test vm
   QEMU_OPTS = "-drive index=2,file=${debianImage}/disk-image.qcow2,read-only,if=virtio";
 
   # a part of the configuration of the test vm
