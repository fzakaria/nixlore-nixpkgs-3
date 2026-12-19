From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_xanmod_latest: 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 22:24:16 +0000
Message-ID: <604830.patch.27567819c727@nixpkgs.nixlore.dev>
In-Reply-To: <604830@nixpkgs.nixlore.dev>
References: <604830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604830/commits/27567819c727ea2f11152b32865960f0d593cf65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.3.9-xanmod1..7.3.10-xanmod1?from_project_id=51590166

(cherry picked from commit 3e6eeb40424b3457612e34cc10867a112c2fc467)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c2cb4762d57e..e8bb152796a4 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -23,8 +23,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.3.9";
-      hash = "sha256-/Y0F4h3p886O5SXZWBtpUC8euTAVqtNOXVyer3F8i9c=";
+      version = "7.3.10";
+      hash = "sha256-HAviaRyHxsU7qZJJcFoBWbhqd10dbHMzkeRRshheQF4=";
     };
   };
 
