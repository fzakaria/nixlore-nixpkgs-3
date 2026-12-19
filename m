From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_xanmod: 6.18.68 -> 6.18.69
Date: Sat, 19 Dec 2026 22:24:06 +0000
Message-ID: <604829.patch.c3386c773aba@nixpkgs.nixlore.dev>
In-Reply-To: <604829@nixpkgs.nixlore.dev>
References: <604829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604829/commits/c3386c773abab7127d73cddd2857b64d83ab6591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.69-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.68-xanmod1..6.18.69-xanmod1?from_project_id=51590166

(cherry picked from commit 879ca6aa41bc746bd755c4df48b234c0ee7fce57)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 3bea14fc7958..e19957606d61 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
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
