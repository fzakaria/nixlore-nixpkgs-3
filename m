From: "Okinan" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/zeronet: fix uid/gid removal date
Date: Thu, 29 Aug 2019 01:01:04 +0000
Message-ID: <67666.patch.02b5a5a9199e@nixpkgs.nixlore.dev>
In-Reply-To: <67666@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666/commits/02b5a5a9199e7db489d7e79e2926a3312648cb89
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 82f835247b76..987c10f3a030 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -328,7 +328,7 @@
       qemu-libvirtd = 301;
       # kvm = 302; # unused
       # render = 303; # unused
-      # zeronet = 304; # removed 2019-01-03
+      # zeronet = 304; # removed 2019-10-03
       lirc = 305;
       lidarr = 306;
       slurm = 307;
@@ -629,7 +629,7 @@
       qemu-libvirtd = 301;
       kvm = 302; # default udev rules from systemd requires these
       render = 303; # default udev rules from systemd requires these
-      # zeronet = 304; # removed 2019-01-03
+      # zeronet = 304; # removed 2019-10-03
       lirc = 305;
       lidarr = 306;
       slurm = 307;
