From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sqsh: remove trailing whitespace in the Nix file
Date: Tue, 06 Jan 2015 14:47:19 +0000
Message-ID: <5605.patch.fd26805059ad@nixpkgs.nixlore.dev>
In-Reply-To: <5605@nixpkgs.nixlore.dev>
References: <5605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5605/commits/fd26805059ad9f5a96acf5b32a04be36c80e6c2d
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqsh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/sqsh/default.nix b/pkgs/development/tools/sqsh/default.nix
index 15a6985b8bf7..7c9d70528d5b 100644
--- a/pkgs/development/tools/sqsh/default.nix
+++ b/pkgs/development/tools/sqsh/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
     export SYBASE=${freetds}
     '';
 
-  buildInputs = [ 
-    freetds 
+  buildInputs = [
+    freetds
     readline
   ];
 
