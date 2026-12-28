From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/63] perlPackages.HTTPEntityParser: 0.25 -> 0.26
Date: Mon, 28 Dec 2026 03:13:23 +0000
Message-ID: <608321.patch.0aa861a88473@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/0aa861a88473f7ddd251347585b86ff6d2a437b9
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031323.UvsRHcrrGMgNLJdjE2tHqdtV17iUaM8YGGlVhdiJcGE@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 21c15cc37224..d327d1b7e269 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17092,10 +17092,10 @@ with self;
 
   HTTPEntityParser = buildPerlModule {
     pname = "HTTP-Entity-Parser";
-    version = "0.25";
+    version = "0.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/HTTP-Entity-Parser-0.25.tar.gz";
-      hash = "sha256-OozQ2Muj0XzYwE7oLXNB36okfb3ZSknrlLU/aeSD7Do=";
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/HTTP-Entity-Parser-0.26.tar.gz";
+      hash = "sha256-m6DGVGhP3TVb1Arr0qVWcASux9LIPVvqAgpz1qtHcMw=";
     };
     propagatedBuildInputs = [
       HTTPMultiPartParser
