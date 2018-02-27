From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 02:36:20 +0000
Message-ID: <35697.patch.f0bf02787c0f@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697/commits/f0bf02787c0fe79ac7923a73505c13bc75d75b7f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld --version` and found version 3.1
- found 3.1 with grep in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1
- found 3.1 in filename of file in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1

cc "@relrod"
---
 pkgs/development/libraries/hamlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
index 3ea70fd49908..4d29e8a90450 100644
--- a/pkgs/development/libraries/hamlib/default.nix
+++ b/pkgs/development/libraries/hamlib/default.nix
@@ -3,12 +3,12 @@
 
 stdenv.mkDerivation rec {
   pname = "hamlib";
-  version = "1.2.15.3";
+  version = "3.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/${pname}/${name}.tar.gz";
-    sha256 = "0ppp6fc2h9d8p30j2s9wlqd620kmnny4wd8fc3jxd6gxwi4lbjm2";
+    sha256 = "0klr1ibn5zqmy3z7669jah52spf9phrqphjzdbywrxlgx31h88v8";
   };
 
   buildInputs = [ perl perlPackages.ExtUtilsMakeMaker python2 swig gd libxml2
