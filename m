From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llvmPackages_git: 24.0.0-unstable-2026-12-13 -> 24.0.0-unstable-2026-12-20
Date: Mon, 14 Dec 2026 03:33:59 +0000
Message-ID: <602172.patch.21968c18adf0@nixpkgs.nixlore.dev>
In-Reply-To: <602172@nixpkgs.nixlore.dev>
References: <602172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602172/commits/21968c18adf01e462902290c3f7d2bcf5d878043
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214033359.eupWBDuAbe2a6UjajDzH6BBGmMx-QuMHmUDtEobe1VQ@z>

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 668b25399780..9ea4920cf1d2 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "0858176afd64e98867971256a24dd1d988404500";
-      rev-version = "24.0.0-unstable-2026-12-13";
-      sha256 = "sha256-zLQEmOzfFmnV+nvu73C9ajyiJWX9/OMvu3d2KPhSiaI=";
+      rev = "08afea691b34a9a9e956919959a765afff3e0bc5";
+      rev-version = "24.0.0-unstable-2026-12-20";
+      sha256 = "sha256-feReKRQJ4FbhPGY4wOYosuQYhJ9BBAvOxX8csJIHewg=";
     };
   }
   // llvmVersions;
