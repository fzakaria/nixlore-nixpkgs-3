From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httplz: sort correctly in all-packages.nix
Date: Sat, 27 Apr 2019 04:00:56 +0000
Message-ID: <60304.patch.18821f199b41@nixpkgs.nixlore.dev>
In-Reply-To: <60304@nixpkgs.nixlore.dev>
References: <60304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60304/commits/18821f199b41e0ed7d09013f54f00b4d98db7e16
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49ecc3fa40f9..27d17c18c434 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1689,8 +1689,6 @@ in
 
   nx-libs = callPackage ../tools/X11/nx-libs { };
 
-  httplz = callPackage ../tools/networking/httplz { };
-
   nyx = callPackage ../tools/networking/nyx { };
 
   onboard = callPackage ../applications/misc/onboard { };
@@ -3524,6 +3522,8 @@ in
 
   httping = callPackage ../tools/networking/httping {};
 
+  httplz = callPackage ../tools/networking/httplz { };
+
   httpfs2 = callPackage ../tools/filesystems/httpfs { };
 
   httpstat = callPackage ../tools/networking/httpstat { };
