From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semantic-release: 25.0.9 -> 26.0.2
Date: Mon, 16 Nov 2026 17:23:48 +0000
Message-ID: <589101.patch.6da99604249c@nixpkgs.nixlore.dev>
In-Reply-To: <589101@nixpkgs.nixlore.dev>
References: <589101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589101/commits/6da99604249c56a30025158a6fe4c5ffd2323781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index e8b440d23d78..8d6895959b34 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "semantic-release";
-  version = "25.0.9";
+  version = "26.0.2";
 
   src = fetchFromGitHub {
     owner = "semantic-release";
     repo = "semantic-release";
     rev = "v${version}";
-    hash = "sha256-ZDJ9yoZovMR+C9LJOqa4PhHG/TnUGfDv0stXmcm3wmc=";
+    hash = "sha256-A4dNF9j5/A6fUnlcliA5UVRupzDNGdK9sjvcaAm0bCU=";
   };
 
-  npmDepsHash = "sha256-De5kBSqArFMczd6e/dgMQIRF8jAn3+2V5PQ6tS09TKI=";
+  npmDepsHash = "sha256-GA0waoiTiUik8kGlCoMGnD7vELAjcBquNtMYHnjI6Ws=";
 
   dontNpmBuild = true;
 
