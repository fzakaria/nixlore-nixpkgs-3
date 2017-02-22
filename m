From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.tinycss: 0.3 -> 0.4
Date: Wed, 22 Feb 2017 13:33:16 +0000
Message-ID: <23077.patch.534e98f447fc@nixpkgs.nixlore.dev>
In-Reply-To: <23077@nixpkgs.nixlore.dev>
References: <23077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23077/commits/534e98f447fc58f6fd81c7b0694434f849165d04
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d083494e3cd..ed81829e2288 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5382,11 +5382,11 @@ in {
 
   tinycss = buildPythonPackage rec {
     name = "tinycss-${version}";
-    version = "0.3";
+    version = "0.4";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/t/tinycss/${name}.tar.gz";
-      sha256 = "1pichqra4wk86142hqgvy9s5x6c5k5zhy8l9qxr0620pqk8spbd4";
+      sha256 = "12306fb50e5e9e7eaeef84b802ed877488ba80e35c672867f548c0924a76716e";
     };
 
     buildInputs = with self; [ pytest ];
