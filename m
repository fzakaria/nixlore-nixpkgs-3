From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/63] perlPackages.EmailMIME: 1.953 -> 1.955
Date: Mon, 28 Dec 2026 03:12:46 +0000
Message-ID: <608321.patch.9e7397d314e3@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/9e7397d314e39dbc04639ee6743584dace5c6d94
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fd3a85d96a06..0ba7a20dea56 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12112,10 +12112,10 @@ with self;
 
   EmailMIME = buildPerlPackage {
     pname = "Email-MIME";
-    version = "1.953";
+    version = "1.955";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-MIME-1.953.tar.gz";
-      hash = "sha256-mPsGeFBpmiJLq8NI8c7+MNdExg2okC56XOnYt+c99zU=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-MIME-1.955.tar.gz";
+      hash = "sha256-ywzqrI8DsPeP80sG9dVtycvBQuVsXZSqTGSStd0rMIE=";
     };
     propagatedBuildInputs = [
       EmailAddressXS
