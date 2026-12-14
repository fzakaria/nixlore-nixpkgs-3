From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.CGI: 4.72 -> 5.02
Date: Mon, 14 Dec 2026 06:28:04 +0000
Message-ID: <602212.patch.7491a5dbd1db@nixpkgs.nixlore.dev>
In-Reply-To: <602212@nixpkgs.nixlore.dev>
References: <602212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602212/commits/7491a5dbd1db0c92c3105fd6f1252daf441cee6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leejo/CGI.pm/releases/tag/v5.01 points to
https://github.com/leejo/CGI.pm/pull/279

> Most changes only affect malicious or malformed requests. Review the
following before upgrading; full details are in the Changes file. [...]

https://github.com/leejo/CGI.pm/releases/tag/v5.02

(cherry picked from commit 530e332d412805e6dfc09e2c21a46dc060961561)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a11a47b58dc0..cc0201a6ac8b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4446,10 +4446,10 @@ with self;
 
   CGI = buildPerlPackage {
     pname = "CGI";
-    version = "4.72";
+    version = "5.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.72.tar.gz";
-      hash = "sha256-urwcpy2xiAg6HDgS3r6IxEc7lDsffGYigc1XxYCovdk=";
+      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-5.02.tar.gz";
+      hash = "sha256-R2N60EE8Un4A4SSdFNugwjQHOtS+8JdG+v1z3YXe1mU=";
     };
     buildInputs = [
       TestDeep
