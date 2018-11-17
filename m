From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] exiv2: 0.27-rc1 -> 0.27-rc2
Date: Sat, 17 Nov 2018 13:48:35 +0000
Message-ID: <50496.patch.594377598650@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496/commits/59437759865029a1d8d383b54ff73ca9732d0397
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/exiv2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index 863c9e578289..397dce088e2e 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -2,13 +2,13 @@
 , cmake }:
 
 stdenv.mkDerivation rec {
-  name = "exiv2-0.27-rc1";
+  name = "exiv2-0.27-rc2";
 
   src = fetchFromGitHub rec {
     owner = "exiv2";
     repo  = "exiv2";
-    rev = "a099f24";
-    sha256 = "1nk5zy7rrf9sv4275gh3pd7k9bxh2h04fg4582d99s4s77gbr4c5";
+    rev = "0.27-RC2";
+    sha256 = "04zcfspdg5ypyky3g8p1mxbfy8i083iqbaihnjk6cqnhf6w6pq6r";
   };
 
   outputs = [ "out" "dev" ];
