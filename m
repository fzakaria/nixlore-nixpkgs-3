From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux_xanmod_latest: 7.3.10 -> 7.3.10-xanmod2
Date: Sat, 19 Dec 2026 22:24:18 +0000
Message-ID: <604830.patch.4d6487f2f092@nixpkgs.nixlore.dev>
In-Reply-To: <604830@nixpkgs.nixlore.dev>
References: <604830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604830/commits/4d6487f2f092c87efa0906bb8a1906a75a9eb2be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.10-xanmod2.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.10-xanmod1..7.3.10-xanmod2?from_project_id=51590166

(cherry picked from commit 1e8492d4ca806c5e463007008a6d339da6d796ec)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 13120bf9c10e..7f5ba1505e5f 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -25,7 +25,8 @@ let
     # ./update-xanmod.sh main
     main = {
       version = "7.3.10";
-      hash = "sha256-HAviaRyHxsU7qZJJcFoBWbhqd10dbHMzkeRRshheQF4=";
+      hash = "sha256-D40gj2tA+a31tOPSoPBI0xssmSjv8xUhKpXjb55VnHI=";
+      suffix = "xanmod2";
     };
   };
 
