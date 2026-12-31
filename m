From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucenepp: 3.0.9-unstable-2026-01-25 -> 3.0.10
Date: Thu, 31 Dec 2026 09:28:37 +0000
Message-ID: <609756.patch.cf0d034f7758@nixpkgs.nixlore.dev>
In-Reply-To: <609756@nixpkgs.nixlore.dev>
References: <609756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609756/commits/cf0d034f77581c0b9095fda0261a28f517246612
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucenepp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lucenepp/package.nix b/pkgs/by-name/lu/lucenepp/package.nix
index d39f251e4df7..bd490c142dac 100644
--- a/pkgs/by-name/lu/lucenepp/package.nix
+++ b/pkgs/by-name/lu/lucenepp/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lucene++";
-  version = "3.0.9-unstable-2026-01-25";
+  version = "3.0.10";
 
   src = fetchFromGitHub {
     owner = "luceneplusplus";
     repo = "LucenePlusPlus";
-    rev = "f11e0895cf1dd7d6a68a0a736f13414f1e37ef7a";
-    hash = "sha256-3q1iRWTbd+PHIBM5mCfJ1h5ssxBeyao/CkRhyvApND8=";
+    rev = "rel_${version}";
+    hash = "sha256-Y8C44PCXuPvQanMpH261pNB5iB+wI3JVF7WiiU4+8Q8=";
   };
 
   nativeBuildInputs = [ cmake ];
