From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/63] perlPackages.MIMETools: 5.522 -> 5.524
Date: Mon, 28 Dec 2026 03:12:59 +0000
Message-ID: <608321.patch.2b6ab98bfa02@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/2b6ab98bfa0261a0785eb4d4aeceb0dad5a30fd4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index afd486b5441d..049190d8a562 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22005,10 +22005,10 @@ with self;
 
   MIMETools = buildPerlPackage {
     pname = "MIME-tools";
-    version = "5.522";
+    version = "5.524";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-5.522.tar.gz";
-      hash = "sha256-zQe1PUgdGYaWwCxi8DS8EEaOqxV0QFFd4AJegLD0kz8=";
+      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-5.524.tar.gz";
+      hash = "sha256-xvQOFoL6YA6KqNCpfYmwW9OoP8plPdm2PohXrYVIHrU=";
     };
     propagatedBuildInputs = [ MailTools ];
     buildInputs = [ TestDeep ];
