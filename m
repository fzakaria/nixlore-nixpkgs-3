From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_xanmod: 6.18.68 -> 6.18.69
Date: Sat, 19 Dec 2026 21:08:01 +0000
Message-ID: <604799.patch.879ca6aa41bc@nixpkgs.nixlore.dev>
In-Reply-To: <604799@nixpkgs.nixlore.dev>
References: <604799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604799/commits/879ca6aa41bc746bd755c4df48b234c0ee7fce57
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219210801.8l1_fuMK4TWyx6zdqeBn06dOS1xw5_0N2bmqbK40Ek4@z>

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.69-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.68-xanmod1..6.18.69-xanmod1?from_project_id=51590166
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 2252b2211c0d..c2cb4762d57e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -17,8 +17,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.68";
-      hash = "sha256-yxuYgdOHVpZXDKVHWHMSzXB3nvp8dnGC3oDyx6yUOLY=";
+      version = "6.18.69";
+      hash = "sha256-42BK3OtlAofFuVm6gc1DsIWJhNNzny8Kz5pGdsETLK4=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
