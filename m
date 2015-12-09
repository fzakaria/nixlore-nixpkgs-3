From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] python bsddb3: 6.1.0 -> 6.1.1
Date: Wed, 09 Dec 2015 09:11:17 +0000
Message-ID: <11572.patch.dbdfda7871b0@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572/commits/dbdfda7871b096a76bb9ab3f3706a614a3de3bff
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af2fd384386d..5a188d488d7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1675,11 +1675,11 @@ in modules // {
 
   bsddb3 = buildPythonPackage rec {
     name = "bsddb3-${version}";
-    version = "6.1.0";
+    version = "6.1.1";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/b/bsddb3/${name}.tar.gz";
-      sha256 = "05gx3rfgq1qrgdmpd6hri6y5l97bh1wczvb6x853jchwi7in6cdi";
+      sha256 = "6f21b0252125c07798d784c164ef135ad153d226c01b290258ee1c5b9e7c4dd3";
     };
 
     buildInputs = [ pkgs.db ];
