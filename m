From: "Robin Gloster" <robin@loc-com.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix cargo sha
Date: Thu, 16 Jul 2015 19:37:52 +0000
Message-ID: <8862.patch.8fe069b34e71@nixpkgs.nixlore.dev>
In-Reply-To: <8862@nixpkgs.nixlore.dev>
References: <8862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8862/commits/8fe069b34e71b79ab1c21684bde41bffd67b1389
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #8566
---
 pkgs/development/tools/build-managers/cargo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
index d849ad5de944..9e76f468e35c 100644
--- a/pkgs/development/tools/build-managers/cargo/default.nix
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -11,7 +11,7 @@ buildRustPackage rec {
   src = fetchgit {
     url = "https://github.com/rust-lang/cargo.git";
     rev = "refs/tags/0.3.0";
-    sha256 = "1ckb2xd7nm8357imw6b1ci2ar8grnihzan94kvmjrijq6sz8yv9i";
+    sha256 = "053rvkjqn9ry2hqryy05kqps6i73wg126a3dvschzgkym09kr1r6";
     leaveDotGit = true;
   };
 
