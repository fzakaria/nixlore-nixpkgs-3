From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] oslo-utils: 2.6.0 -> 2.8.0
Date: Fri, 11 Mar 2016 12:07:18 +0000
Message-ID: <13835.patch.35e5573823cc@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/35e5573823cc9ec41b1ce9f442b82b32dc389eb9
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38627bc0e48e..d21e715283bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13543,11 +13543,11 @@ in modules // {
 
   oslo-utils = buildPythonPackage rec {
     name = "oslo.utils-${version}";
-    version = "2.6.0";
+    version = "2.8.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/oslo.utils/${name}.tar.gz";
-      sha256 = "1prgi03nxkcykyja821qkycsqlnpyzw17mpvj8qf3pjmgb9gv1fy";
+      sha256 = "11l0jv26imcxa3n6rx8jm5fbkylfq4wqb1plh2cfvybq6l5vl2q1";
     };
 
     propagatedBuildInputs = with self; [ pbr Babel six iso8601 pytz netaddr netifaces
