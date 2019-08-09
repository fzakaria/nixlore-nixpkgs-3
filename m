From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] [cpan2nix] perlPackages.MCE: 1.838 -> 1.841
Date: Fri, 09 Aug 2019 12:02:36 +0000
Message-ID: <66381.patch.0b11f7369c29@nixpkgs.nixlore.dev>
In-Reply-To: <66381@nixpkgs.nixlore.dev>
References: <66381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66381/commits/0b11f7369c299c2b977f2b650e809ec3770c3686
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a6b1bec443bd..b6c190a5802f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9783,10 +9783,10 @@ let
 
   MCE = buildPerlPackage {
      pname = "MCE";
-     version = "1.838";
+     version = "1.841";
      src = fetchurl {
-       url = mirror://cpan/authors/id/M/MA/MARIOROY/MCE-1.838.tar.gz;
-       sha256 = "1xg63kd2la5zh7cvapv1l1wsxjallj4xv5l15bdp8jl3vvffwdhi";
+       url = mirror://cpan/authors/id/M/MA/MARIOROY/MCE-1.841.tar.gz;
+       sha256 = "0jgh7h8y9rqjcb7az83ypww3lzajr0p8m9lbhfq7x27v6i0l2aas";
      };
      meta = {
        description = "Many-Core Engine for Perl providing parallel processing capabilities";
