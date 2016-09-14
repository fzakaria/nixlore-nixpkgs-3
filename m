From: "Wink Saville" <wink@saville.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update llvm and clang aliases for 3.9.0
Date: Wed, 14 Sep 2016 18:51:07 +0000
Message-ID: <18600.patch.2614d1e124ba@nixpkgs.nixlore.dev>
In-Reply-To: <18600@nixpkgs.nixlore.dev>
References: <18600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18600/commits/2614d1e124ba360099519e73df426167fd01b507
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b66f7f48e37..e40b012a8e01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4407,6 +4407,7 @@ in
 
   clang = llvmPackages.clang;
 
+  clang_39 = llvmPackages_39.clang;
   clang_38 = llvmPackages_38.clang;
   clang_37 = llvmPackages_37.clang;
   clang_36 = llvmPackages_36.clang;
@@ -4933,6 +4934,7 @@ in
 
   llvm = llvmPackages.llvm;
 
+  llvm_39 = llvmPackages_39.llvm;
   llvm_38 = llvmPackages_38.llvm;
   llvm_37 = llvmPackages_37.llvm;
   llvm_36 = llvmPackages_36.llvm;
