From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/63] perlPackages.CPAN: 2.36 -> 2.43
Date: Mon, 28 Dec 2026 03:13:07 +0000
Message-ID: <608321.patch.217a6023cbfb@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/217a6023cbfb873971229bda42607582060643e3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2e078f3ea99a..48b2063a3927 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6744,10 +6744,10 @@ with self;
 
   CPAN = buildPerlPackage {
     pname = "CPAN";
-    version = "2.36";
+    version = "2.43";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AN/ANDK/CPAN-2.36.tar.gz";
-      hash = "sha256-HXKl60DliOPBDx88hckC6HGxaDdH1ncjOvd3yCv8kJ4=";
+      url = "mirror://cpan/authors/id/A/AN/ANDK/CPAN-2.43.tar.gz";
+      hash = "sha256-YTK4GJbI10d0vay07cpsHt77GqlylWz5bgStQmx38gw=";
     };
     propagatedBuildInputs = [
       ArchiveZip
