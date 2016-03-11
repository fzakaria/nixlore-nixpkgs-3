From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] oslo-service: 0.10.0 -> 0.13.0
Date: Fri, 11 Mar 2016 12:07:21 +0000
Message-ID: <13835.patch.54fac9548535@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/54fac9548535b43ed7eb59ccdb468da43cd58b81
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b270c336ad2..bbc3231129d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13910,11 +13910,11 @@ in modules // {
 
   oslo-service = buildPythonPackage rec {
     name = "oslo.service-${version}";
-    version = "0.10.0";
+    version = "0.13.0";
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/o/oslo.service/oslo.service-0.10.0.tar.gz";
-      sha256 = "1pcnimc2a50arcgq355ad9lramf6y1yv974swgfj6w90v5c6p9gz";
+      url = "https://pypi.python.org/packages/source/o/oslo.service/${name}.tar.gz";
+      sha256 = "1ci6sxdp92l6b591xf24lfmhzs75cvj1hiv4kpwhx97837xqdps4";
     };
 
     propagatedBuildInputs = with self; [
