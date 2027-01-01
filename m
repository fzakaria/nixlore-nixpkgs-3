From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade: 3.3.2 -> 3.3.3
Date: Fri, 01 Jan 2027 09:06:08 +0000
Message-ID: <610087.patch.1380959cc533@nixpkgs.nixlore.dev>
In-Reply-To: <610087@nixpkgs.nixlore.dev>
References: <610087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610087/commits/1380959cc5332fc59afb7c924592582121bac62a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101090608.mt2s64h38-HWe-u1uYChoiPAPmU38MEMTb_5KG6Slig@z>

---
 pkgs/by-name/sl/slade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 400c2254b77c..91134f6e337a 100644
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
+    hash = "sha256-z3Psq/S/e9GoCGmuXDDEUxBAu3R/FCuAb+zEZw75/FQ=";
   };
 
   patches = [ ./remove-fetchcontent.patch ];
