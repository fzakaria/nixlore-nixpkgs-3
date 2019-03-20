From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.BusinessHours: 0.12 -> 0.13
Date: Wed, 20 Mar 2019 17:40:27 +0000
Message-ID: <57978.patch.262c30dae215@nixpkgs.nixlore.dev>
In-Reply-To: <57978@nixpkgs.nixlore.dev>
References: <57978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57978/commits/262c30dae2153aac614e39e26b30c6c2aaad3a4a
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 044fff3dedbc..07e48408a80c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -885,10 +885,10 @@ let
   };
 
   BusinessHours = buildPerlPackage rec {
-    name = "Business-Hours-0.12";
+    name = "Business-Hours-0.13";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RU/RUZ/Business-Hours-0.12.tar.gz;
-      sha256 = "15c5g278m1x121blspf4bymxp89vysizr3z6s1g3sbpfdkrn4gyv";
+      url = "mirror://cpan/authors/id/B/BP/BPS/${name}.tar.gz";
+      sha256 = "a807fe3ffbb84ffa5396711acce75764f3a49f24236467350c71c8a77a5c3ec2";
     };
     propagatedBuildInputs = [ SetIntSpan ];
     meta = {
