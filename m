From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/63] perlPackages.CacheCache: 1.08 -> 2.00
Date: Mon, 28 Dec 2026 03:12:29 +0000
Message-ID: <608321.patch.d59856cb3dd2@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/d59856cb3dd2c0e3824e842c791c04001aa3eaf7
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 84757fe8b389..3794e5750b9b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3022,10 +3022,10 @@ with self;
 
   CacheCache = buildPerlPackage {
     pname = "Cache-Cache";
-    version = "1.08";
+    version = "2.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Cache-Cache-1.08.tar.gz";
-      hash = "sha256-0sf9Xbpd0BC32JI1FokLtsz2tfGIzLafNcsP1sAx0eg=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Cache-Cache-2.00.tar.gz";
+      hash = "sha256-5yyA0hlMoPTaQB9bX28uXePdhzjEIr224cPBQqK47gc=";
     };
     propagatedBuildInputs = [
       DigestSHA1
