From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rebase and update version
Date: Tue, 02 Feb 2016 21:44:08 +0000
Message-ID: <12780.patch.c302587ae84a@nixpkgs.nixlore.dev>
In-Reply-To: <12780@nixpkgs.nixlore.dev>
References: <12780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12780/commits/c302587ae84aacd3b3d2629ba80ddb70cc5ca144
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a94b3fde802..bd6ed95f2326 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10429,11 +10429,11 @@ in modules // {
 
   lsi = buildPythonPackage rec {
     name = "lsi-${version}";
-    version = "0.2.0";
+    version = "0.2.2";
     disabled = isPy3k;
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/l/lsi/${name}.tar.gz";
-      sha256 = "0rw5w0kvsqvj6y5dshk8aq4pk7dfy0j9ycmf1r9lk782m71jgzs9";
+      sha256 = "0429iilb06yhsmvj3xp6wyhfh1rp4ndxlhwrm80r97z0w7plrk94";
     };
     propagatedBuildInputs = [
       self.colored
