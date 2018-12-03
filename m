From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python: paste: 3.0.3 -> 3.0.4
Date: Mon, 03 Dec 2018 11:21:31 +0000
Message-ID: <51444.patch.a81088887e23@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444/commits/a81088887e23e1d890b8bd65bbcb7018f833b78f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paste/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
index b0d1492fa3d0..8b731624805c 100644
--- a/pkgs/development/python-modules/paste/default.nix
+++ b/pkgs/development/python-modules/paste/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "paste";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "96b06ff055c4f22a4e5c164551179ed1fa8263bc3ce69b4347c617cd0fcf51f4";
+    sha256 = "16500e43f710e93d94a540ee5f0f7743dee1791bdfc1e65d05703a2f13378207";
   };
 
   checkInputs = [ nose ];
