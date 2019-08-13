From: "Diego Medina" <fmpwizard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.12.7 -> 1.12.8, 1.11.12 -> 1.11.13
Date: Tue, 13 Aug 2019 23:26:54 +0000
Message-ID: <66595.patch.c92d73f67b62@nixpkgs.nixlore.dev>
In-Reply-To: <66595@nixpkgs.nixlore.dev>
References: <66595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66595/commits/c92d73f67b62e6e466463eb3b92aebd99b6c8931
X-GitHub-Login: fmpwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.11.nix | 4 ++--
 pkgs/development/compilers/go/1.12.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
index 56a386d8b97d..1f3b84a92e8c 100644
--- a/pkgs/development/compilers/go/1.11.nix
+++ b/pkgs/development/compilers/go/1.11.nix
@@ -30,11 +30,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.11.12";
+  version = "1.11.13";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "09k9zmq7hhgg0bf1y7rwa0kn7q1vkkr94cmg2iv9lq3najh5nykd";
+    sha256 = "0vr95zb2rky42wfh1jd4fvbm9wcq1mnii0742pfx7j8h7kk83462";
   };
 
   # perl is used for testing go vet
diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
index 098870c98084..1c8620a07b81 100644
--- a/pkgs/development/compilers/go/1.12.nix
+++ b/pkgs/development/compilers/go/1.12.nix
@@ -30,11 +30,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.12.7";
+  version = "1.12.8";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "04rvwj69gmw3bz8pw5pf10r21ar0pgpnswp15nkddf04dxyl9s4m";
+    sha256 = "1wamgb1kk379ys6v9vr60lnvrbnr2vvdshx2ahhpc86yzix2yl79";
   };
 
   # perl is used for testing go vet
