From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux_xanmod_latest: 7.3.10 -> 7.3.10-xanmod2
Date: Sat, 19 Dec 2026 22:24:09 +0000
Message-ID: <604829.patch.ff086f1bb078@nixpkgs.nixlore.dev>
In-Reply-To: <604829@nixpkgs.nixlore.dev>
References: <604829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604829/commits/ff086f1bb078db0fa10fb74f76479690a310f0d0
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
index 512222cec1ee..6d7836c28d03 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,7 +23,8 @@ let
     # ./update-xanmod.sh main
     main = {
       version = "7.3.10";
-      hash = "sha256-HAviaRyHxsU7qZJJcFoBWbhqd10dbHMzkeRRshheQF4=";
+      hash = "sha256-D40gj2tA+a31tOPSoPBI0xssmSjv8xUhKpXjb55VnHI=";
+      suffix = "xanmod2";
     };
   };
 
