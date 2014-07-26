From: "Nicolas Dietrich" <nicodietrich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update python-meld3 from 0.6.10 to 1.0.0
Date: Sat, 26 Jul 2014 21:07:24 +0000
Message-ID: <3383.patch.741c784fa090@nixpkgs.nixlore.dev>
In-Reply-To: <3383@nixpkgs.nixlore.dev>
References: <3383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3383/commits/741c784fa0904486af4c4145993b94ed787b2a56
X-GitHub-Login: nidico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2f3aca49cc5..ed12434280f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4256,11 +4256,11 @@ rec {
 
 
   meld3 = buildPythonPackage rec {
-    name = "meld3-0.6.10";
+    name = "meld3-1.0.0";
 
     src = fetchurl {
-      url = https://pypi.python.org/packages/source/m/meld3/meld3-0.6.10.tar.gz;
-      md5 = "42e58624e9d427be7659d7a28e2b0b6f";
+      url = https://pypi.python.org/packages/source/m/meld3/meld3-1.0.0.tar.gz;
+      md5 = "ca270506dd4ecb20ae26fa72fbd9b0be";
     };
 
     doCheck = false;
