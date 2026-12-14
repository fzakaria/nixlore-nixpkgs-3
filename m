From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.CGI: 4.59 -> 4.72
Date: Mon, 14 Dec 2026 06:28:03 +0000
Message-ID: <602212.patch.ba7e59893cb6@nixpkgs.nixlore.dev>
In-Reply-To: <602212@nixpkgs.nixlore.dev>
References: <602212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602212/commits/ba7e59893cb66e40fa6d2ca9bfdec0d2079797f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leejo/CGI.pm/releases/tag/v4.60
https://github.com/leejo/CGI.pm/releases/tag/v4.61
https://github.com/leejo/CGI.pm/releases/tag/v4.62
https://github.com/leejo/CGI.pm/releases/tag/v4.63
https://github.com/leejo/CGI.pm/releases/tag/v4.64
https://github.com/leejo/CGI.pm/releases/tag/v4.65
https://github.com/leejo/CGI.pm/releases/tag/v4.66
https://github.com/leejo/CGI.pm/releases/tag/v4.67
https://github.com/leejo/CGI.pm/releases/tag/v4.68
https://github.com/leejo/CGI.pm/releases/tag/4.69
https://github.com/leejo/CGI.pm/releases/tag/v4.70
https://github.com/leejo/CGI.pm/releases/tag/v4.71
https://github.com/leejo/CGI.pm/releases/tag/v4.72

(cherry picked from commit 430774ddc6ddc26d4c81b379de6d9fed8b160b20)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2fb6fafb2184..a11a47b58dc0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4446,10 +4446,10 @@ with self;
 
   CGI = buildPerlPackage {
     pname = "CGI";
-    version = "4.59";
+    version = "4.72";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.59.tar.gz";
-      hash = "sha256-be5LibiLEOd8lvPAjRm1hq74M7F6Ql1hiq19KMJi+Rw=";
+      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.72.tar.gz";
+      hash = "sha256-urwcpy2xiAg6HDgS3r6IxEc7lDsffGYigc1XxYCovdk=";
     };
     buildInputs = [
       TestDeep
