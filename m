From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] rust: Fix grammar in comment
Date: Thu, 28 Feb 2019 19:40:23 +0000
Message-ID: <56540.patch.7f6de09751d2@nixpkgs.nixlore.dev>
In-Reply-To: <56540@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540/commits/7f6de09751d24b8af1787dfd67423a8dbb6ce1e5
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 1f43832716bd..8cddb9ea2288 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation {
     rm -v src/test/ui/run-pass/threads-sendsync/sync-send-in-std.rs || true  # FIXME: ???
   '';
 
-  # rustc unfortunately need cmake for compiling llvm-rt but doesn't
+  # rustc unfortunately needs cmake to compile llvm-rt but doesn't
   # use it for the normal build. This disables cmake in Nix.
   dontUseCmakeConfigure = true;
 
