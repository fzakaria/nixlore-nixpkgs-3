From: "Stefan Lau" <github@stefanlau.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustRegistry: 2017-06-25 -> 2017-06-27
Date: Tue, 27 Jun 2017 19:07:39 +0000
Message-ID: <26908.patch.55fc963122e8@nixpkgs.nixlore.dev>
In-Reply-To: <26908@nixpkgs.nixlore.dev>
References: <26908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26908/commits/55fc963122e865e673581881bc15a79c4f930dc7
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index aed51a448739..eb15da9dfdc7 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,13 +7,13 @@
 { stdenv, fetchFromGitHub, git }:
 
 stdenv.mkDerivation {
-  name = "rustRegistry-2017-06-25";
+  name = "rustRegistry-2017-06-27";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "crates.io-index";
-    rev = "9714616bf3b7836cb827d8d1eabef017d730fb5e";
-    sha256 = "02lpmjsqwa16j14y3jzgw4dpzfy001nfyi78x9b8rgp1w3qdjbkr";
+    rev = "de7301b4aa5a933658ab14dba972cc2cab77da1c";
+    sha256 = "0dyx5n789pkmvk7x876v8rnagzp7xc8r2iysj2b70vcsqdvidnax";
   };
   phases = [ "unpackPhase" "installPhase" ];
   installPhase = ''
