From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] python: botocore: 1.11.1 -> 1.11.4
Date: Thu, 30 Aug 2018 15:58:12 +0000
Message-ID: <45792.patch.7b9d1f0a4c91@nixpkgs.nixlore.dev>
In-Reply-To: <45792@nixpkgs.nixlore.dev>
References: <45792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45792/commits/7b9d1f0a4c91fc5ee570f5a87c8022d54449ceaa
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 32e527e8b676..40de7c384e5a 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.11.1";
+  version = "1.11.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5b2d2393c02a082d605dac13c1322c3c553a4d4cf23de7b48268ae7f4a105eb3";
+    sha256 = "284f25a67fa3470314ce78a53e57df8591549652ae31dce1097acefec195b694";
   };
 
   propagatedBuildInputs = [
