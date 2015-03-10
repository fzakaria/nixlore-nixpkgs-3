From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.3.0 -> 2.3.2
Date: Tue, 10 Mar 2015 11:32:10 +0000
Message-ID: <6740.patch.831f0ae1d889@nixpkgs.nixlore.dev>
In-Reply-To: <6740@nixpkgs.nixlore.dev>
References: <6740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6740/commits/831f0ae1d88951afb0d60fe4e6677adbf3c121a1
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix        | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index d31edb04bbe3..a48105fd772b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -9,9 +9,7 @@
 }:
 
 let
-
-  version = "2.3.0";
-
+  version = "2.3.2";
   svn = subversionClient.override { perlBindings = true; };
 
 in
@@ -21,7 +19,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "1jhagfsmn9as6bss0c6zppw0iydcalgmadyywz7kdxbdsqa3mcll";
+    sha256 = "09gqijsjfnxlbsxbxzlvllg37bfs9f4jwa2plqsanmba09i89sqq";
   };
 
   patches = [
