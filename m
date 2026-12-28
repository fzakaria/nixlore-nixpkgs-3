From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/63] perlPackages.CacheFastMmap: 1.60 -> 1.67
Date: Mon, 28 Dec 2026 03:13:15 +0000
Message-ID: <608321.patch.593657598781@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/59365759878193bca9ae74887377723f29a5dc0a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3794e5750b9b..6dea281516b9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3044,10 +3044,10 @@ with self;
 
   CacheFastMmap = buildPerlPackage {
     pname = "Cache-FastMmap";
-    version = "1.60";
+    version = "1.67";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROBM/Cache-FastMmap-1.60.tar.gz";
-      hash = "sha256-my07Cu8JXSxZs1akSClQ0MOiLoTm5puXu5bcwe3GQv8=";
+      url = "mirror://cpan/authors/id/R/RO/ROBM/Cache-FastMmap-1.67.tar.gz";
+      hash = "sha256-cpVs6ysU0c0nMYlMuHWyxKI/hCgFTEfqsM1T6tCAW+o=";
     };
     buildInputs = [ TestDeep ];
     meta = {
