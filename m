From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python: buttersink: 0.6.8 -> 0.6.9
Date: Sat, 28 Jul 2018 10:33:12 +0000
Message-ID: <44173.patch.22cac57e0125@nixpkgs.nixlore.dev>
In-Reply-To: <44173@nixpkgs.nixlore.dev>
References: <44173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44173/commits/22cac57e0125e9f8433d06ca58cb136d2b01dbc8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/buttersink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buttersink/default.nix b/pkgs/development/python-modules/buttersink/default.nix
index 29f5ff5dccd2..b13251e1ca75 100644
--- a/pkgs/development/python-modules/buttersink/default.nix
+++ b/pkgs/development/python-modules/buttersink/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "buttersink";
-  version = "0.6.8";
+  version = "0.6.9";
   disabled = isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "04gc63kfcqkw4qba5rijqk01xiphf04yk7hky9180ii64v2ip0j3";
+    sha256 = "c9c05982c44fbb85f17b7ef0e8bee11f375c03d89bcba50cbc2520013512107a";
   };
 
   propagatedBuildInputs = [ boto crcmod psutil ];
