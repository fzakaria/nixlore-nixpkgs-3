From: "lodi" <anthony.lodi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] refreshed version and switched to YYYY-MM-DD format
Date: Sun, 05 Jan 2020 05:57:48 +0000
Message-ID: <76971.patch.3f29bb9338ac@nixpkgs.nixlore.dev>
In-Reply-To: <76971@nixpkgs.nixlore.dev>
References: <76971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76971/commits/3f29bb9338ac13579f8c80cc9a5402302ef3239e
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index d05468464c22..b66897204adb 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "edwinb";
     repo = "Idris2";
-    rev = "bf5b2298e068ebeaddd70b695426f52ebe67c1ab";
-    sha256 = "1ixmdy4zbllmpwmvmmqv1rj9a2y243pggf42pdqkvrkjw50zqlyj";
+    rev = "751fd1f36a55dfe17eccd4732d603796e1705ab";
+    sha256 = "097wyj8k4aavsw8b11gq1dgcjsycw2zf9vhzrazzjmxmpcyh1sz3";
   };
 
-  version = "0.0.0";
+  version = "2020-01-11";
 
   nativeBuildInputs = [ idris makeWrapper ];
 
