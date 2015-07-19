From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] super-user-spark: use dashes in package name
Date: Sun, 19 Jul 2015 20:10:00 +0000
Message-ID: <8894.patch.7b838d416cb6@nixpkgs.nixlore.dev>
In-Reply-To: <8894@nixpkgs.nixlore.dev>
References: <8894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8894/commits/7b838d416cb6652d0f4ca5a89e3353e5858b6da5
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5670c7ebf558..e05b29c9740a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3006,7 +3006,7 @@ let
 
   super = callPackage ../tools/security/super { };
 
-  superUserSpark = haskellPackages.callPackage ../applications/misc/super_user_spark { };
+  super-user-spark = haskellPackages.callPackage ../applications/misc/super_user_spark { };
 
   ssdeep = callPackage ../tools/security/ssdeep { };
 
