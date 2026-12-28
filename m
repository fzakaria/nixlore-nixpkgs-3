From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/63] perlPackages.NetNetmask: 2.0002 -> 3.001
Date: Mon, 28 Dec 2026 03:12:55 +0000
Message-ID: <608321.patch.191f84365af5@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/191f84365af5c740e4207db1be5bb1fb4aff197b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index be9450f6cb4d..525f530d499e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26209,10 +26209,10 @@ with self;
 
   NetNetmask = buildPerlPackage {
     pname = "Net-Netmask";
-    version = "2.0002";
+    version = "3.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMASLAK/Net-Netmask-2.0002.tar.gz";
-      hash = "sha256-JKmy58a8wTAteXROukwCG/PeR/FJqvrM2U+bBC/dv5Q=";
+      url = "mirror://cpan/authors/id/J/JM/JMASLAK/Net-Netmask-3.001.tar.gz";
+      hash = "sha256-AyjQJNk6IMSdE9tFQ1jpbgZsJtuaI0//JGCekvDcCkI=";
     };
     buildInputs = [
       Test2Suite
