From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] slade: 3.3.2 -> 3.3.3
Date: Fri, 01 Jan 2027 23:11:45 +0000
Message-ID: <610349.patch.93e139d39eaf@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/93e139d39eaf7f3122f727747ba52fb8ba2aa2a6
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 400c2254b77c..82894adb876f 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slade";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
     tag = finalAttrs.version;
-    hash = "sha256-ZcMF4ISxYvQZyefDGw1/eB/ewoAy4Uq9M09yoApGpEc=";
+    hash = "sha256-T9AL3mKTwbX6MgRDHh2bbvdVeqRgTg961M0S0waQQbc=";
   };
 
   patches = [ ./remove-fetchcontent.patch ];
