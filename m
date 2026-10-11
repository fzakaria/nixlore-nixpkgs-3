From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.14.1 -> 3.15.1
Date: Sun, 11 Oct 2026 14:21:18 +0000
Message-ID: <572832.patch.17392492cbf5@nixpkgs.nixlore.dev>
In-Reply-To: <572832@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832/commits/17392492cbf561ca541a969fb93cf8bc381a6c69
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
