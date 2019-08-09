From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] [cpan2nix] perlPackages.CPANPerlReleases: 3.94 -> 4.08
Date: Fri, 09 Aug 2019 12:02:24 +0000
Message-ID: <66381.patch.48fce19d2343@nixpkgs.nixlore.dev>
In-Reply-To: <66381@nixpkgs.nixlore.dev>
References: <66381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66381/commits/48fce19d2343d96c33db216b5a1d48db84e5b337
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0858130faa0a..e0877301a6fd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3120,10 +3120,10 @@ let
 
   CPANPerlReleases = buildPerlPackage {
     pname = "CPAN-Perl-Releases";
-    version = "3.94";
+    version = "4.08";
     src = fetchurl {
-      url = mirror://cpan/authors/id/B/BI/BINGOS/CPAN-Perl-Releases-3.94.tar.gz;
-      sha256 = "12g3mdl8lziz218a5rlflhbd295paqfqq5f9ylkdr00pnss5jfnp";
+      url = mirror://cpan/authors/id/B/BI/BINGOS/CPAN-Perl-Releases-4.08.tar.gz;
+      sha256 = "00fdq7q2i42ww8b8lsvbswkssccnbpxp2lnd8j6vbzddzr3p5qgv";
     };
     meta = {
       homepage = https://github.com/bingos/cpan-perl-releases;
