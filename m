From: =?utf-8?q?Andr=C3=A9_Stylianos_Ramos?= <andre.stylianos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joker: 0.9.4 -> 0.9.5
Date: Wed, 08 Aug 2018 23:26:17 +0000
Message-ID: <44776.patch.21c7b3bb370c@nixpkgs.nixlore.dev>
In-Reply-To: <44776@nixpkgs.nixlore.dev>
References: <44776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44776/commits/21c7b3bb370ca47946682ff6dc1a33a50c7a4b20
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/joker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
index 790450d5bb06..5b8ae7e9eccf 100644
--- a/pkgs/development/interpreters/joker/default.nix
+++ b/pkgs/development/interpreters/joker/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "joker-${version}";
-  version = "0.9.4";
+  version = "0.9.5";
 
   goPackagePath = "github.com/candid82/joker";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     rev = "v${version}";
     owner = "candid82";
     repo = "joker";
-    sha256 = "15q9w93yjc5zl9z45mkcfizgz5r3mzbkah0ng0hdxf0qqy6b09w8";
+    sha256 = "1sgxz0z6p92k1rhs5095l952a2db5w9yb2jy6cgglxw2arihxxb7";
   };
 
   preBuild = "go generate ./...";
