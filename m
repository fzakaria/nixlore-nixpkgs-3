From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python: rabbitpy: 0.26.2 -> 1.0.0
Date: Mon, 12 Nov 2018 13:20:10 +0000
Message-ID: <50269.patch.b360de74e582@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/b360de74e582903ad8bb823bc94bf33ac05622ba
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rabbitpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rabbitpy/default.nix b/pkgs/development/python-modules/rabbitpy/default.nix
index b9ec712759bd..9e6b9dc0d673 100644
--- a/pkgs/development/python-modules/rabbitpy/default.nix
+++ b/pkgs/development/python-modules/rabbitpy/default.nix
@@ -7,12 +7,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.26.2";
+  version = "1.0.0";
   pname = "rabbitpy";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0pgijv7mgxc4sm7p9s716dhl600l8isisxzyg4hz7ng1sk09p1w3";
+    sha256 = "54d33746d0c6a686417cd354346803945df0740b39fb92842d259387100db126";
   };
 
   buildInputs = [ mock nose ];
