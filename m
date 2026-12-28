From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/63] perlPackages.SQLAbstract: 2.000003 -> 2.000004
Date: Mon, 28 Dec 2026 03:13:05 +0000
Message-ID: <608321.patch.63b79ad14702@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/63b79ad14702856268c16dcf99298861907a340d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 80951a096cf8..adbee8bf2bbd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31469,10 +31469,10 @@ with self;
 
   SQLAbstract = buildPerlPackage {
     pname = "SQL-Abstract";
-    version = "2.000003";
+    version = "2.000004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GE/GETTY/SQL-Abstract-2.000003.tar.gz";
-      hash = "sha256-KXE8sZlJtCDBJmoRYwqZYVUs1QlD6q/wTIt6ykQklZI=";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/SQL-Abstract-2.000004.tar.gz";
+      hash = "sha256-DZtsF6cYOU8oeIPwGvr+odmXyfBzRiFL5ZUv5qIj57I=";
     };
     buildInputs = [
       DataDumperConcise
