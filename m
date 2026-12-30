From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] examine: 2.0.0 -> 3.0.0
Date: Wed, 30 Dec 2026 06:08:29 +0000
Message-ID: <609303.patch.c78ce323b13f@nixpkgs.nixlore.dev>
In-Reply-To: <609303@nixpkgs.nixlore.dev>
References: <609303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609303/commits/c78ce323b13f36f1ad732f019acbccf85d83d03f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230060829.7PqfVMF9kt1pA8zgzxqF_naX8OPllug-KDwZ5xWAB54@z>

---
 pkgs/by-name/ex/examine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/examine/package.nix b/pkgs/by-name/ex/examine/package.nix
index e55e7959ce1e..6b863f5bcff8 100644
--- a/pkgs/by-name/ex/examine/package.nix
+++ b/pkgs/by-name/ex/examine/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "examine";
-  version = "2.0.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "examine";
     tag = finalAttrs.version;
-    hash = "sha256-6U8reOzeqamX/MG/mWbso+kjuZQ6cK8j9XhuEtGZ1q4=";
+    hash = "sha256-2+gMjnnv/O6n3oePG3GCkvQYxkfOY+rtuGvnGZ2nUTY=";
   };
 
-  cargoHash = "sha256-V+ClzaG7LnkOl84j5mVGJPTLVfaVqxaSH7ufmjXdwyM=";
+  cargoHash = "sha256-SqFOHiRaZNVUdYFCtZX+Yle1pjfKK8uD7oh+e4kgmgk=";
 
   nativeBuildInputs = [
     just
