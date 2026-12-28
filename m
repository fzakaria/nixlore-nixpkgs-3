From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/63] perlPackages.EmailSimple: 2.218 -> 2.220
Date: Mon, 28 Dec 2026 03:12:44 +0000
Message-ID: <608321.patch.108656daf2eb@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/108656daf2eb8bc0f731fd4ac27afc8226b6b3e6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bf8e9569c97d..e77d70d2d1ec 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12282,10 +12282,10 @@ with self;
 
   EmailSimple = buildPerlPackage {
     pname = "Email-Simple";
-    version = "2.218";
+    version = "2.220";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-Simple-2.218.tar.gz";
-      hash = "sha256-Lc4daP3pnVPbnKQ+IRtpsWm6Lvrs+HpVyzOpM2BHyW0=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-Simple-2.220.tar.gz";
+      hash = "sha256-p1p3rbISS8mwfc++5WYfcHPjUJXAFFEag4aCQ7VktwI=";
     };
     propagatedBuildInputs = [ EmailDateFormat ];
     meta = {
