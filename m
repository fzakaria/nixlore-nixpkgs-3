From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-Test-Warnings: 0.021 -> 0.026
Date: Sat, 30 Jan 2016 20:42:22 +0000
Message-ID: <12702.patch.52df157c60d1@nixpkgs.nixlore.dev>
In-Reply-To: <12702@nixpkgs.nixlore.dev>
References: <12702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12702/commits/52df157c60d169337dc8b81c2b389a6e28e00692
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1e8dfa91d2d2..9101c9221715 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11954,10 +11954,10 @@ let self = _self // overrides; _self = with self; {
   };
 
   TestWarnings = buildPerlPackage rec {
-    name = "Test-Warnings-0.021";
+    name = "Test-Warnings-0.026";
     src = fetchurl {
       url = "mirror://cpan/authors/id/E/ET/ETHER/${name}.tar.gz";
-      sha256 = "0i1crkhqfl5gs55i5nrvsw3xy946ajgnvp4gqrzvsn1x6cp1i2nr";
+      sha256 = "ae2b68b1b5616704598ce07f5118efe42dc4605834453b7b2be14e26f9cc9a08";
     };
     buildInputs = [ TestTester if_ CPANMetaCheck ModuleMetadata ];
     meta = {
