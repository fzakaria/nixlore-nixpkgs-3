From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sile: note manual comes precompiled in tarball
Date: Wed, 15 Jan 2020 08:44:30 +0000
Message-ID: <77738.patch.870e509ef7ca@nixpkgs.nixlore.dev>
In-Reply-To: <77738@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738/commits/870e509ef7ca897884cde0c705f73da68bc1f260
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/sile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 354f3c482444..fddf8020d3b9 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   checkPhase = ''
-    make documentation examples
+    make examples
   '';
 
   postInstall = ''
