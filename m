From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] more typos
Date: Sun, 24 Apr 2016 22:52:53 +0000
Message-ID: <14962.patch.84cfeafe2912@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/84cfeafe2912f56a711b29cca9d25aa8654cea0c
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.8/llvm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/3.8/llvm.nix b/pkgs/development/compilers/llvm/3.8/llvm.nix
index 67f69a357b46..cf3cea020d66 100644
--- a/pkgs/development/compilers/llvm/3.8/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.8/llvm.nix
@@ -50,7 +50,7 @@ in stdenv.mkDerivation rec
   ] ++ stdenv.lib.optional enableSharedLibraries
   [
       "-DBUILD_SHARED_LIBS=OFF" # make libLLVM.so have no dynamic dependencies
-      "-DLLVM_BUILD_LLVM_DYLIB_ON"
+      "-DLLVM_BUILD_LLVM_DYLIB=ON"
       "-DLLVM_DYLIB_EXPORT_ALL=ON"
   ]
     ++ stdenv.lib.optional (!isDarwin)
