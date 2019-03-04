From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_12: set meta.branch to 1.12
Date: Mon, 04 Mar 2019 22:02:10 +0000
Message-ID: <56852.patch.8d81234fca9e@nixpkgs.nixlore.dev>
In-Reply-To: <56852@nixpkgs.nixlore.dev>
References: <56852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56852/commits/8d81234fca9ef2fa295b40e80bdd0ffd70b2f18e
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.12.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
index 7a02bac3fdaf..d7bbd4eaf0fc 100644
--- a/pkgs/development/compilers/go/1.12.nix
+++ b/pkgs/development/compilers/go/1.12.nix
@@ -234,7 +234,7 @@ stdenv.mkDerivation rec {
   disallowedReferences = [ goBootstrap ];
 
   meta = with stdenv.lib; {
-    branch = "1.11";
+    branch = "1.12";
     homepage = http://golang.org/;
     description = "The Go Programming language";
     license = licenses.bsd3;
