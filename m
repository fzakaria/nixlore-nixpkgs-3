From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_latest: switch to llvmPackages_10
Date: Sun, 05 Apr 2020 21:33:08 +0000
Message-ID: <84397.patch.84a6aad54b9d@nixpkgs.nixlore.dev>
In-Reply-To: <84397@nixpkgs.nixlore.dev>
References: <84397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84397/commits/84a6aad54b9db2644fcc5313d129ebdb11e941ed
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bcf1a2ddf40..db67df75781f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8790,7 +8790,7 @@ in
     stdenv = gcc7Stdenv;
   });
 
-  llvmPackages_latest = llvmPackages_9; # llvmPackages_10: when out of RC
+  llvmPackages_latest = llvmPackages_10;
 
   lorri = callPackage ../tools/misc/lorri {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
