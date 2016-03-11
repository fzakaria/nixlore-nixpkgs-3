From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] oslo-middleware: 2.9.0 -> 3.0.0
Date: Fri, 11 Mar 2016 12:07:19 +0000
Message-ID: <13835.patch.130d017af3b6@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/130d017af3b6b61566b9ce75285eb9a889b383d3
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d21e715283bb..c6901e6412a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13560,11 +13560,11 @@ in modules // {
 
   oslo-middleware = buildPythonPackage rec {
     name = "oslo.middleware-${version}";
-    version = "2.9.0";
+    version = "3.0.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/oslo.middleware/${name}.tar.gz";
-      sha256 = "14acinchdpmc1in39mz9kh1h2rd1ygwg3zdhbwzrlhy8wbzzi4w9";
+      sha256 = "0ix353842dv3s0r6wsmvbsj39hv48iif1ri87r6k80ga99qdw2qf";
     };
 
     propagatedBuildInputs = with self; [
