From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/63] perlPackages.URI: 5.36 -> 5.40
Date: Mon, 28 Dec 2026 03:13:21 +0000
Message-ID: <608321.patch.904c6db23968@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/904c6db23968bb122c59cd45869c39e30a9e4f92
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031321.cmC2qcrf14UglEVfY74i9l-HcjHb2yg59PaVaWZhAMQ@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index adda76adf214..2ebe667fcd8b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38187,10 +38187,10 @@ with self;
 
   URI = buildPerlPackage {
     pname = "URI";
-    version = "5.36";
+    version = "5.40";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/URI-5.36.tar.gz";
-      hash = "sha256-MnGeV0E9tuGEkuEEcHuVwiEN9jdhTFEuc2jJ7DwveDs=";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/URI-5.40.tar.gz";
+      hash = "sha256-710u8Jmhokpug//lQ95zM3gF09OcALhPogXXJa0aG2M=";
     };
     propagatedBuildInputs = [ MIMEBase32 ];
     buildInputs = [
