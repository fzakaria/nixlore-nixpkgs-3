From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] vcversioner: 2.14.0.0 -> 2.16.0.0
Date: Fri, 01 Sep 2017 16:39:58 +0000
Message-ID: <28858.patch.a70b1ca7637b@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/a70b1ca7637b2d1d5ee2314f38bc768c2544f104
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 884c88f802f4..253c8b9c0584 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9989,11 +9989,11 @@ in {
 
   vcversioner = buildPythonPackage rec {
     name = "vcversioner-${version}";
-    version = "2.14.0.0";
+    version = "2.16.0.0";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/v/vcversioner/vcversioner-${version}.tar.gz";
-      sha256 = "11ivq1bm7v0yb4nsfbv9m7g7lyjn112gbvpjnjz8nv1fx633dm5c";
+      sha256 = "16z10sm78jd7ca3jbkgc3q5i8a8q7y1h21q1li21yy3rlhbhrrns";
     };
 
     meta = with stdenv.lib; {
