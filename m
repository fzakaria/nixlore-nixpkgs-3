From: "Sivaram Balakrishnan" <sivaram1992@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update haskell machines-io and machines-directory libraries
Date: Tue, 06 Jan 2015 18:33:06 +0000
Message-ID: <5610.patch.f8f562708519@nixpkgs.nixlore.dev>
In-Reply-To: <5610@nixpkgs.nixlore.dev>
References: <5610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5610/commits/f8f5627085195e488f9a9b4ef7601c33d968fdb3
X-GitHub-Login: sivteck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sivaram Balakrishnan <sivaram1992@gmail.com>
---
 .../libraries/haskell/machines-directory/default.nix         | 5 ++---
 pkgs/development/libraries/haskell/machines-io/default.nix   | 5 ++---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/haskell/machines-directory/default.nix b/pkgs/development/libraries/haskell/machines-directory/default.nix
index dadae68668ad..3cd67af354e2 100644
--- a/pkgs/development/libraries/haskell/machines-directory/default.nix
+++ b/pkgs/development/libraries/haskell/machines-directory/default.nix
@@ -4,10 +4,9 @@
 
 cabal.mkDerivation (self: {
   pname = "machines-directory";
-  version = "0.0.0.1";
-  sha256 = "1npgh7f5czx6r3s05y48rs6xkrgpv3if38apwnbvi4ignmsfsvyx";
+  version = "0.2.0.0";
+  sha256 = "1b1jv23ijhm51nggxrncjhz24k4pl4nvj6s9h3jabr0gsnsb8y2v";
   buildDepends = [ filepath machines machinesIo transformers ];
-  jailbreak = true;
   meta = {
     homepage = "http://github.com/aloiscochard/machines-io";
     description = "Directory (system) utilities for the machines library";
diff --git a/pkgs/development/libraries/haskell/machines-io/default.nix b/pkgs/development/libraries/haskell/machines-io/default.nix
index f66bfae6730a..c724b7df62b6 100644
--- a/pkgs/development/libraries/haskell/machines-io/default.nix
+++ b/pkgs/development/libraries/haskell/machines-io/default.nix
@@ -4,10 +4,9 @@
 
 cabal.mkDerivation (self: {
   pname = "machines-io";
-  version = "0.1.0.0";
-  sha256 = "07ky1j9ihn493a8q2g1pc0ynam1mkzdi4hjs74kpfnlvl9x6ic7g";
+  version = "0.2.0.0";
+  sha256 = "0qjbfwyhscjmjbfj709kb9xr5p3yz4v21aq2g4dv1abqwgf85x03";
   buildDepends = [ chunkedData machines transformers ];
-  jailbreak = true;
   meta = {
     homepage = "http://github.com/aloiscochard/machines-io";
     description = "IO utilities for the machines library";
