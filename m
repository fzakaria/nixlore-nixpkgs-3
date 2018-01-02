From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vndr: 20170511-0cb33a0 -> 20171005-b57c579
Date: Tue, 02 Jan 2018 09:52:20 +0000
Message-ID: <33322.patch.114cb09c5c95@nixpkgs.nixlore.dev>
In-Reply-To: <33322@nixpkgs.nixlore.dev>
References: <33322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33322/commits/114cb09c5c950b3bca881dd2f4b383284c5f4a4a
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/vndr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
index 66fdb1841e40..2a4ddaf80398 100644
--- a/pkgs/development/tools/vndr/default.nix
+++ b/pkgs/development/tools/vndr/default.nix
@@ -2,8 +2,8 @@
 
 buildGoPackage rec {
   name = "vndr-${version}";
-  version = "20170511-${lib.strings.substring 0 7 rev}";
-  rev = "0cb33a0eb64c8ca73b8e2939a3430b22fbb8d3e3";
+  version = "20171005-${lib.strings.substring 0 7 rev}";
+  rev = "b57c5799efd5ed743f347a025482babf01ba963e";
 
   goPackagePath = "github.com/LK4D4/vndr";
   excludedPackages = "test";
@@ -12,7 +12,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "LK4D4";
     repo = "vndr";
-    sha256 = "02vdr59xn79hffayfcxg29nf62rdc33a60i104fgj746kcswgy5n";
+    sha256 = "15mmy4a06jgzvlbjbmd89f0xx695x8wg7jqi76kiz495i6figk2v";
   };
 
   meta = {
