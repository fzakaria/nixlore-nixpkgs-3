From: "DarkScythe97" <darknx97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix indentation
Date: Sun, 11 Feb 2018 03:58:32 +0000
Message-ID: <34829.patch.589cb128ec0a@nixpkgs.nixlore.dev>
In-Reply-To: <34829@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829/commits/589cb128ec0a19a6d39f91f72b976b483ac3741a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/oxipng/default.nix | 30 +++++++++++++-------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/graphics/oxipng/default.nix b/pkgs/tools/graphics/oxipng/default.nix
index 0458c2fdf997..1a2b5b19e37a 100644
--- a/pkgs/tools/graphics/oxipng/default.nix
+++ b/pkgs/tools/graphics/oxipng/default.nix
@@ -1,22 +1,22 @@
 { stdenv, fetchFromGitHub, rustPlatform }:
 
 rustPlatform.buildRustPackage rec {
-	version = "1.0.0";
-	name = "oxipng-${version}";
+  version = "1.0.0";
+  name = "oxipng-${version}";
 
-	src = fetchFromGitHub {
-		owner = "shssoichiro";
-		repo = "oxipng";
-		rev = "v${version}";
-		sha256 = "1w3y9qy72sfz6zv1iizp843fd39rf1qfh7b9mllbn5w8w4hd658w";
-	};
+  src = fetchFromGitHub {
+    owner = "shssoichiro";
+    repo = "oxipng";
+    rev = "v${version}";
+    sha256 = "1w3y9qy72sfz6zv1iizp843fd39rf1qfh7b9mllbn5w8w4hd658w";
+  };
 
-	cargoSha256 = "0mj45svb0nly3cl5d1fmm7nh2zswxpgb56g9xnb4cks5186sn5fi";
+  cargoSha256 = "0mj45svb0nly3cl5d1fmm7nh2zswxpgb56g9xnb4cks5186sn5fi";
 
-	meta = with stdenv.lib; {
-		homepage = https://github.com/shssoichiro/oxipng;
-		description = "A lossless PNG compression optimizer";
-		license = licenses.mit;
-		platforms = platforms.all;
-	};
+  meta = with stdenv.lib; {
+    homepage = https://github.com/shssoichiro/oxipng;
+    description = "A lossless PNG compression optimizer";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
 }
