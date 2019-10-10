From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] [cpan2nix] perlPackages.FileSlurp: 9999.25 -> 9999.26
Date: Thu, 10 Oct 2019 22:25:09 +0000
Message-ID: <70938.patch.0afebda8f5c4@nixpkgs.nixlore.dev>
In-Reply-To: <70938@nixpkgs.nixlore.dev>
References: <70938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70938/commits/0afebda8f5c49c7b58c18d68731c407b71355681
X-GitHub-Login: nixkoenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bba2eb9993470886576bdeb125d42cd65a1f31a9)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 32498592392e..1306fb7f5afe 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5988,12 +5988,12 @@ let
   };
 
   FileSlurp = buildPerlPackage {
-    name = "File-Slurp-9999.25";
+    name = "File-Slurp-9999.26";
     # WARNING: check on next update if deprecation warning is gone
     patches = [ ../development/perl-modules/File-Slurp/silence-deprecation.patch ];
     src = fetchurl {
-      url = mirror://cpan/authors/id/C/CA/CAPOEIRAB/File-Slurp-9999.25.tar.gz;
-      sha256 = "1hg3bhf5m78d77p4174cnldd75ppyrvr5rkc8w289ihvwsx9gsn7";
+      url = mirror://cpan/authors/id/C/CA/CAPOEIRAB/File-Slurp-9999.26.tar.gz;
+      sha256 = "0c09ivl50sg9j75si6cahfp1wgvhqawakb6h5j6hlca6vwjqs9qy";
     };
     meta = {
       description = "Simple and Efficient Reading/Writing/Modifying of Complete Files";
