From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.paypalhttp: fix build
Date: Fri, 25 Dec 2026 17:05:57 +0000
Message-ID: <607304.patch.54d5ebe48073@nixpkgs.nixlore.dev>
In-Reply-To: <607304@nixpkgs.nixlore.dev>
References: <607304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607304/commits/54d5ebe48073332cfdf67a0ecca977b15a5584fc
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paypalhttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paypalhttp/default.nix b/pkgs/development/python-modules/paypalhttp/default.nix
index 362eff693d03..4c033d6d6718 100644
--- a/pkgs/development/python-modules/paypalhttp/default.nix
+++ b/pkgs/development/python-modules/paypalhttp/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "paypalhttp";
-  version = "1.0.0";
+  version = "1.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "paypal";
     repo = "paypalhttp_python";
-    tag = version;
+    tag = "1.0.0";
     hash = "sha256-3ihcpYtpcejPkiyf4g4jveyNU6flQB2sv9EZ5Pd7tUc=";
   };
 
