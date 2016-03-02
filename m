From: "Kevin Marsh" <kevinmarsh3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] django: 1.8.9 -> 1.8.10
Date: Wed, 02 Mar 2016 15:24:50 +0000
Message-ID: <13616.patch.061c62a38cfd@nixpkgs.nixlore.dev>
In-Reply-To: <13616@nixpkgs.nixlore.dev>
References: <13616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13616/commits/061c62a38cfd5185671fe5bc609f0144b18e46df
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da2c8cdd1817..12c5b52addb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7862,12 +7862,12 @@ in modules // {
 
   django_1_8 = buildPythonPackage rec {
     name = "Django-${version}";
-    version = "1.8.9";
+    version = "1.8.10";
     disabled = pythonOlder "2.7";
 
     src = pkgs.fetchurl {
       url = "http://www.djangoproject.com/m/releases/1.8/${name}.tar.gz";
-      sha256 = "1qyjpdpsj1n5lx10vak9bwl554br01wbn0kjhy7646i00y2js0gw";
+      sha256 = "08qsgnqq97rg4v80kmbkccr9hm90nw4zh6c46xblk64lnqgb3rfj";
     };
 
     # too complicated to setup
