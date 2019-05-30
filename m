From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python: clikit: 0.2.3 -> 0.2.4
Date: Thu, 30 May 2019 06:52:41 +0000
Message-ID: <62245.patch.0cc6072e7b11@nixpkgs.nixlore.dev>
In-Reply-To: <62245@nixpkgs.nixlore.dev>
References: <62245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62245/commits/0cc6072e7b119e25643cb916fc4f79f4fff22e3f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clikit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
index 0d5247c02e05..d8179d2e3b64 100644
--- a/pkgs/development/python-modules/clikit/default.nix
+++ b/pkgs/development/python-modules/clikit/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonPackage rec {
   pname = "clikit";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0zr1s0xhk62p9a6zcp5whvsb27lddyk8gx03k9l8q18jp7y3igbv";
+    sha256 = "d6807cf4a41e6b981b056075c0aefca2db1dabc597ed18fa4d92b8b2e2678835";
   };
 
   propagatedBuildInputs = [
