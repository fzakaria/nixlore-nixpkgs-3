From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.3.8 -> 7.3.9
Date: Mon, 14 Dec 2026 21:20:11 +0000
Message-ID: <602498.patch.5c23aa794c34@nixpkgs.nixlore.dev>
In-Reply-To: <602498@nixpkgs.nixlore.dev>
References: <602498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602498/commits/5c23aa794c34065841fac36624285c26d5d8fe4e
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
index 332509dca7ca..2252b2211c0d 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,8 +23,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.8";
-      hash = "sha256-P9s2pL9sacjqmqm/tBePthjvDK6NWXWQH1yaVit5FrM=";
+      version = "7.3.9";
+      hash = "sha256-/Y0F4h3p886O5SXZWBtpUC8euTAVqtNOXVyer3F8i9c=";
     };
   };
 
