From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] [cpan2nix] perlPackages.PerlTidy: 20190915 -> 20200110
Date: Wed, 05 Feb 2020 21:12:36 +0000
Message-ID: <79293.patch.3d3d38df4fcc@nixpkgs.nixlore.dev>
In-Reply-To: <79293@nixpkgs.nixlore.dev>
References: <79293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79293/commits/3d3d38df4fccfbd60a6f7b7296886414a33940a1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9ddfbcf26f3e..e5256c547e22 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14596,8 +14596,8 @@ let
     pname = "Perl-Tidy";
     version = "20200110";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHANCOCK/Perl-Tidy-${version}.tar.gz";
-      sha256 = "11l0isqr7ysrm1y07lrla0ns1x3wvjw8im4kk50rsh22iyw3mhf8";
+      url = mirror://cpan/authors/id/S/SH/SHANCOCK/Perl-Tidy-20200110.tar.gz;
+      sha256 = "c8c13ab88f42409d419993d488b8dc7cf4a02d5034d3037ca859fb93b18e8086";
     };
     meta = {
       description = "Indent and reformat perl scripts";
