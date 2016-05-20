From: "Taylor \"Nekroze\" Lawson" <nekroze.lawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Corrected sha256 hash
Date: Fri, 20 May 2016 11:39:25 +0000
Message-ID: <15572.patch.acfde2ce6bf9@nixpkgs.nixlore.dev>
In-Reply-To: <15572@nixpkgs.nixlore.dev>
References: <15572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15572/commits/acfde2ce6bf9a418416b390f51fc154157722853
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index bc61681b253b..db2bbedfa6e7 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "https://github.com/ldc-developers/ldc.git";
     rev = "refs/tags/v${version}";
-    sha256 = "1jbvl4iv7r50lxrdiqpdgp5b0kv3igy9sz12cyr3nkjs0fkr54sx";
+    sha256 = "12xbzc9b0hhgda8n0125yn4g545qpazhfpv8hjr26pc8qjg9rlq4";
     fetchSubmodules = true;
   };
 
