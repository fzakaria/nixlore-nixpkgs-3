From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Apppapersway: 3.003 -> 4.001
Date: Tue, 22 Dec 2026 17:31:30 +0000
Message-ID: <606046.patch.55f6624bb46f@nixpkgs.nixlore.dev>
In-Reply-To: <606046@nixpkgs.nixlore.dev>
References: <606046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606046/commits/55f6624bb46f5083ee4a6a2bb31b010dbdf5245e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 87880f6f8a72..0a8cd5cbc7f8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1347,10 +1347,10 @@ with self;
 
   Apppapersway = buildPerlPackage rec {
     pname = "App-papersway";
-    version = "3.003";
+    version = "4.001";
     src = fetchurl {
       url = "mirror://cpan/authors/id/S/SP/SPWHITTON/App-papersway-${version}.tar.gz";
-      hash = "sha256-NzfifKVXV5OQkisHlRkQjF3xNzaERzHuhLg0mA2oDzQ=";
+      hash = "sha256-nsnZ5KwGqP2exXeMfOp8KdyvK5GtI2O+Z3HGMuMgOT8=";
     };
     buildInputs = [
       AnyEvent
