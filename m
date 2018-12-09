From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] comment
Date: Sun, 09 Dec 2018 05:05:25 +0000
Message-ID: <51771.patch.3d95f8a221ff@nixpkgs.nixlore.dev>
In-Reply-To: <51771@nixpkgs.nixlore.dev>
References: <51771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51771/commits/3d95f8a221ff48611f356936536b243d7daedb29
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba701ef3297b5af3673df2d4d6a1b187a1e08930)
---
 pkgs/development/compilers/llvm/7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index 2526f1ab17e7..ba0ad884bbd0 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -9,7 +9,7 @@ let
   version = release_version + "rc3"; # differentiating these is important for rc's
 
   fetch = name: sha256: fetchurl {
-    name = "${name}-${release_version}.src.tar.xz";
+    name = "${name}-${release_version}.src.tar.xz"; # Hopefully yields same hash with final release
     url = "http://prereleases.llvm.org/${release_version}/rc3/${name}-${version}.src.tar.xz";
     inherit sha256;
   };
