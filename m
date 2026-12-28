From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/63] perlPackages.URITemplate: 0.24 -> 0.25
Date: Mon, 28 Dec 2026 03:13:22 +0000
Message-ID: <608321.patch.9ea0a134cd6f@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/9ea0a134cd6f4179f660dd58e127d7a6a03bebaa
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031322.nvur3UmFCDX1tKtSU4VH6_G39Dv7arOTVphTBCp6R5w@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2ebe667fcd8b..2e078f3ea99a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38363,10 +38363,10 @@ with self;
 
   URITemplate = buildPerlPackage {
     pname = "URI-Template";
-    version = "0.24";
+    version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BR/BRICAS/URI-Template-0.24.tar.gz";
-      hash = "sha256-aK4tYbV+FNytD4Kvr/3F7AW1B6HpyN9aphOKqipbEd4=";
+      url = "mirror://cpan/authors/id/B/BR/BRICAS/URI-Template-0.25.tar.gz";
+      hash = "sha256-GPrPbfTeyBIFmCMjVAegBk2a2pgS1wwz0R/Ti/vzsDc=";
     };
     propagatedBuildInputs = [ URI ];
     meta = {
