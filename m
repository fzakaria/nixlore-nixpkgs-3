From: "Paul Woolcock" <pwoolcoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update pythonPackages.keyring and pythonPackages.six
Date: Thu, 26 Jun 2014 15:40:29 +0000
Message-ID: <3097.patch.1749c9021608@nixpkgs.nixlore.dev>
In-Reply-To: <3097@nixpkgs.nixlore.dev>
References: <3097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3097/commits/1749c90216080592bf7d24f7229f0c1f50e3f4e5
X-GitHub-Login: pwoolcoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f21bf4f4df93..8351d1c7dfbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3709,11 +3709,11 @@ rec {
   };
 
   keyring = buildPythonPackage rec {
-    name = "keyring-3.2";
+    name = "keyring-3.8";
 
     src = fetchurl {
       url    = "https://pypi.python.org/packages/source/k/keyring/${name}.zip";
-      sha256 = "1flccphpyrb8y8dra2fq2s2v3fg615d77kjjmzl0gmiidabkkdqf";
+      sha256 = "ef0b1a18aaf6792b73a6a6ce8c2f9c1a01dd27d4a5c0aab277fe3dce96fbaaef";
     };
 
     meta = with stdenv.lib; {
@@ -7067,11 +7067,11 @@ rec {
 
 
   six = buildPythonPackage rec {
-    name = "six-1.3.0";
+    name = "six-1.7.2";
 
     src = fetchurl {
       url = "http://pypi.python.org/packages/source/s/six/${name}.tar.gz";
-      md5 = "ec47fe6070a8a64c802363d2c2b1e2ee";
+      md5 = "4c26276583b01dfc73474cb32327af91";
     };
 
     # error: invalid command 'test'
