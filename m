From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.14.1 -> 3.15.1
Date: Fri, 25 Dec 2026 17:04:25 +0000
Message-ID: <607302.patch.2a0095a8df58@nixpkgs.nixlore.dev>
In-Reply-To: <607302@nixpkgs.nixlore.dev>
References: <607302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607302/commits/2a0095a8df58b5d50e7af84d03be06568d12f14b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libgeos/geos/compare/3.14.1...3.15.1

Changelog: https://github.com/libgeos/geos/releases/tag/3.15.1
---
 pkgs/by-name/ge/geos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7d34f8ee7afb..fe88f9780f9f 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geos";
-  version = "3.14.1";
+  version = "3.15.1";
 
   src = fetchFromGitHub {
     owner = "libgeos";
     repo = "geos";
     tag = finalAttrs.version;
-    hash = "sha256-lOf14Qva/bbbiywbSE7GbkDQftjY0RudTOaqjllnsj4=";
+    hash = "sha256-VBEWOMDQ2jWYBUkxXWDqtXaR3gSJmdShBs4hYhyAR1w=";
   };
 
   nativeBuildInputs = [ cmake ];
