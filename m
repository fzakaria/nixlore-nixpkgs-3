From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux_xanmod: 6.18.69 -> 6.18.69-xanmod2
Date: Sat, 19 Dec 2026 22:24:17 +0000
Message-ID: <604830.patch.5ca41d45138a@nixpkgs.nixlore.dev>
In-Reply-To: <604830@nixpkgs.nixlore.dev>
References: <604830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604830/commits/5ca41d45138ad043d83a5a0069d332884d562ec0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.69-xanmod2.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.69-xanmod1..6.18.69-xanmod2?from_project_id=51590166

(cherry picked from commit a8abff745a5ad9ec26d7cf8b215e50a5802b38da)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index e8bb152796a4..13120bf9c10e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -18,8 +18,9 @@ let
     # ./update-xanmod.sh lts
     lts = {
       version = "6.18.69";
-      hash = "sha256-42BK3OtlAofFuVm6gc1DsIWJhNNzny8Kz5pGdsETLK4=";
+      hash = "sha256-6vUjHl6rFJs2KIXjb3b1x0mcOnlD5+bYRhL5N55tJsI=";
       isLTS = true;
+      suffix = "xanmod2";
     };
     # ./update-xanmod.sh main
     main = {
