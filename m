From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] revert date change
Date: Fri, 09 Mar 2018 11:45:54 +0000
Message-ID: <36630.patch.54c4fc880589@nixpkgs.nixlore.dev>
In-Reply-To: <36630@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630/commits/54c4fc880589138dfe553292318cfb94f997db33
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpp-gsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
index 97e797d5456a..833275c72bd0 100644
--- a/pkgs/development/libraries/cpp-gsl/default.nix
+++ b/pkgs/development/libraries/cpp-gsl/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "GSL-unstable";
-  version = "2018-03-06";
+  version = "2017-02-15";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
