From: "Roberto Di Remigio" <roberto.diremigio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cachy: 0.2.0 -> 0.3.0
Date: Wed, 18 Dec 2019 13:58:18 +0000
Message-ID: <75871.patch.2f4259f02792@nixpkgs.nixlore.dev>
In-Reply-To: <75871@nixpkgs.nixlore.dev>
References: <75871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75871/commits/2f4259f02792ff35add85329a4800d9bbb88a61a
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cachy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cachy/default.nix b/pkgs/development/python-modules/cachy/default.nix
index d5c3428fcc1f..9101086914b2 100644
--- a/pkgs/development/python-modules/cachy/default.nix
+++ b/pkgs/development/python-modules/cachy/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "cachy";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0v6mjyhgx6j7ya20bk69cr3gdzdkdf6psay0h090rscclgji65dp";
+    sha256 = "1cb9naly8ampzlky7h74n5wj628l7jkpsh0c0jz0namlrvs82r8q";
   };
 
   propagatedBuildInputs = [
