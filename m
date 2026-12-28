From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/63] perlPackages.YAMLTiny: 1.74 -> 1.78
Date: Mon, 28 Dec 2026 03:13:20 +0000
Message-ID: <608321.patch.aee86024a1de@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/aee86024a1de378fde82fee25b1f0bb37d1ae975
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031320.eRYZsBUVlerTeCN-mLzwT7t_9TGeo9CxpN9X2gsLKkk@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 46a820daf3ba..38b7566e002a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39769,10 +39769,10 @@ with self;
 
   YAMLTiny = buildPerlPackage {
     pname = "YAML-Tiny";
-    version = "1.74";
+    version = "1.78";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/YAML-Tiny-1.74.tar.gz";
-      hash = "sha256-ezjKn1084kIwpri9wfR/Wy2zSOf3+WZsJvWVVjbjPWw=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/YAML-Tiny-1.78.tar.gz";
+      hash = "sha256-tmdcKooHvA6C47JibOsXtV4TKfKYAt56UUndJqsYnu4=";
     };
     meta = {
       description = "Read/Write YAML files with as little code as possible";
