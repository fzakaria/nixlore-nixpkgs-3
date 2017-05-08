From: "Ben Zhang" <benzhangniu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn: 0.23.2 -> 0.23.4
Date: Mon, 08 May 2017 03:48:27 +0000
Message-ID: <25605.patch.d739f45c86e9@nixpkgs.nixlore.dev>
In-Reply-To: <25605@nixpkgs.nixlore.dev>
References: <25605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25605/commits/d739f45c86e9b45e6fde2eebb0bab9cb74b8d6c2
X-GitHub-Login: ben-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index ff2d48e1a6e9..fd30a179876e 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "yarn-${version}";
-  version = "0.23.2";
+  version = "0.23.4";
 
   src = fetchzip {
     url = "https://github.com/yarnpkg/yarn/releases/download/v${version}/yarn-v${version}.tar.gz";
-    sha256 = "06vqi78q1wsybr4nsh8xjnqmjynljmb36h21j2ffmni1adxf4syq";
+    sha256 = "1jv2fbi10rx6whqn1krn9lrgwpnmzlbfym23m0df4y6k9pfyc9pz";
   };
 
   buildInputs = [makeWrapper nodejs];
