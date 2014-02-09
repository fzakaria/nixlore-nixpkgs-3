From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vala: Update to 0.23.2
Date: Sun, 09 Feb 2014 12:36:55 +0000
Message-ID: <1717.patch.8cf797b1b54e@nixpkgs.nixlore.dev>
In-Reply-To: <1717@nixpkgs.nixlore.dev>
References: <1717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1717/commits/8cf797b1b54eb5ac642f600446afc08f690a40bc
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 95c37edb09a2..8cf5fb9afedc 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -4,8 +4,8 @@
 
 let
   major = "0.23";
-  minor = "1";
-  sha256 = "1m8f2d01r4jqp266mk29qsl68lzh7c258cqd5zzbpbryxszlzdfj";
+  minor = "2";
+  sha256 = "0g22ss9qbm3fqhx4fxhsyfmdc5g1hgdw4dz9d37f4489kl0qf8pl";
 in
 stdenv.mkDerivation rec {
   name = "vala-${major}.${minor}";
