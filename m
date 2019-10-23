From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] [cpan2nix] perlPackages.BerkeleyDB: 0.61 -> 0.63
Date: Wed, 23 Oct 2019 07:41:54 +0000
Message-ID: <71780.patch.ad1db615a79a@nixpkgs.nixlore.dev>
In-Reply-To: <71780@nixpkgs.nixlore.dev>
References: <71780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71780/commits/ad1db615a79a8f5d67bcda52f4310ddd89ea1422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c4f9d9007077..8cf573557508 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -931,11 +931,11 @@ let
 
   BerkeleyDB = buildPerlPackage {
     pname = "BerkeleyDB";
-    version = "0.61";
+    version = "0.63";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PM/PMQS/BerkeleyDB-0.61.tar.gz";
-      sha256 = "0l65v301cz6a9dxcw6a4ps2mnr5zq358yn81favap6i092krggiz";
+      url = mirror://cpan/authors/id/P/PM/PMQS/BerkeleyDB-0.63.tar.gz;
+      sha256 = "1lh2a75cy85hqxlridk862nwzhrp762h74vy27hcbfgb4a6r62by";
     };
 
     preConfigure = ''
