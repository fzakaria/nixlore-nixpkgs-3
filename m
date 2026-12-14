From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvmPackages_git: 24.0.0-unstable-2026-12-20 -> 24.0.0-unstable-2026-12-27
Date: Mon, 14 Dec 2026 03:34:00 +0000
Message-ID: <602172.patch.ea59bd8d4dfa@nixpkgs.nixlore.dev>
In-Reply-To: <602172@nixpkgs.nixlore.dev>
References: <602172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602172/commits/ea59bd8d4dfa0085f4cedc967712c0ea351e71ae
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214033400.TiYRYIu_48npDTB4iDBiKj5CWxKfR9JXA99o8gkhqOs@z>

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 9ea4920cf1d2..c3b21297b230 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "08afea691b34a9a9e956919959a765afff3e0bc5";
-      rev-version = "24.0.0-unstable-2026-12-20";
-      sha256 = "sha256-feReKRQJ4FbhPGY4wOYosuQYhJ9BBAvOxX8csJIHewg=";
+      rev = "c0d4a97f991185906495e98afd967911d9efbd83";
+      rev-version = "24.0.0-unstable-2026-12-27";
+      sha256 = "sha256-mDROpDtAA12BSDyKByzwYZBOICU7uuoBKVyzuRcJDfw=";
     };
   }
   // llvmVersions;
