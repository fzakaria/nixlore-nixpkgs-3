From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] git: update from version 2.5.4 to 2.7.3
Date: Mon, 09 May 2016 09:36:09 +0000
Message-ID: <15317.patch.b30419acfc9f@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/b30419acfc9f0c8eb8a937207a80583b89a65742
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index c984db424a78..eb4a263093cd 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "2.5.4";
+  version = "2.7.3";
   svn = subversionClient.override { perlBindings = true; };
 in
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "0aj773y9jxm9pxjlwnhmamjcg5nkbknq6dbc6d6lg30w9qw2v3g0";
+    sha256 = "1di96q86fq3pdn5d5v4fw9vf58gha5i9b3r880mxlh275n8ngi49";
   };
 
   patches = [
