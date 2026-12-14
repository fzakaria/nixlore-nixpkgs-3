From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.8 -> 7.3.9
Date: Mon, 14 Dec 2026 21:20:02 +0000
Message-ID: <602496.patch.e5ba9fccc0d9@nixpkgs.nixlore.dev>
In-Reply-To: <602496@nixpkgs.nixlore.dev>
References: <602496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602496/commits/e5ba9fccc0d9ec00bc1b0c01f8f8c874408da4a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.8-xanmod1..7.3.9-xanmod1?from_project_id=51590166

(cherry picked from commit 349e59e9cc7e5ba2eb556c7a2bbbd4581bff7461)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 3ca189ecc8d2..3bea14fc7958 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.8";
-      hash = "sha256-P9s2pL9sacjqmqm/tBePthjvDK6NWXWQH1yaVit5FrM=";
+      version = "7.3.9";
+      hash = "sha256-/Y0F4h3p886O5SXZWBtpUC8euTAVqtNOXVyer3F8i9c=";
     };
   };
 
