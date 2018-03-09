From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity: 2.4 -> 2.4.2
Date: Fri, 09 Mar 2018 20:24:14 +0000
Message-ID: <36691.patch.37a78964a4d0@nixpkgs.nixlore.dev>
In-Reply-To: <36691@nixpkgs.nixlore.dev>
References: <36691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36691/commits/37a78964a4d02adc298199aae4b6c802d87ca328
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity -h` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity --help` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity help` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity -v` and found version 2.4.2
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity --version` and found version 2.4.2
- found 2.4.2 with grep in /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2
- found 2.4.2 in filename of file in /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2
---
 pkgs/applications/virtualization/singularity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
index 236cb8f31e66..f14825663eca 100644
--- a/pkgs/applications/virtualization/singularity/default.nix
+++ b/pkgs/applications/virtualization/singularity/default.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation rec {
   name = "singularity-${version}";
-  version = "2.4";
+  version = "2.4.2";
 
   enableParallelBuilding = true;
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     owner = "singularityware";
     repo = "singularity";
     rev = version;
-    sha256 = "1hi1ag1lb2x4djbz4x34wix83ymx0g9mzn2md6yrpiflc1d85rjz";
+    sha256 = "0cpa2yp82g9j64mgr90p75ddk85kbj1qi1r6hy0sz17grqdlaxl4";
   };
 
   nativeBuildInputs = [ autoreconfHook makeWrapper ];
