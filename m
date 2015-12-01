From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.py3status: 2.3 -> 2.7
Date: Tue, 01 Dec 2015 08:12:08 +0000
Message-ID: <11374.patch.f2a6b7013190@nixpkgs.nixlore.dev>
In-Reply-To: <11374@nixpkgs.nixlore.dev>
References: <11374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11374/commits/f2a6b7013190d56f275ef04b3bb32ca2672fb23e
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 580231f7e155..c89829e01274 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5827,10 +5827,10 @@ in modules // {
   };
 
   py3status = buildPythonPackage rec {
-    name = "py3status-2.3";
+    name = "py3status-2.7";
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/py3status/${name}.tar.gz";
-      md5 = "89ad395268c7791ff5d36412b1efeeb9";
+      md5 = "6d65cec6bc69671afa9176963526af88";
     };
     propagatedBuildInputs = with self; [ requests2 ];
     meta = {
