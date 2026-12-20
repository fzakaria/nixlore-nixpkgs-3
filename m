From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: 0.5.11 -> 0.5.13
Date: Sun, 20 Dec 2026 11:12:51 +0000
Message-ID: <605028.patch.6e814dba9e73@nixpkgs.nixlore.dev>
In-Reply-To: <605028@nixpkgs.nixlore.dev>
References: <605028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605028/commits/6e814dba9e73c966925d4c009052b919a55d9185
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index c38f29fd6847..f6c0e6c5ce20 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -17,16 +17,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fresh";
-  version = "0.5.11";
+  version = "0.5.13";
 
   src = fetchFromGitHub {
     owner = "sinelaw";
     repo = "fresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y35+z91W8wxgNcKqsyHTAsqKyHYjDTNu5Tn/XztL9iw=";
+    hash = "sha256-j0V32EqIxgDzud5u+asnkXgHiwFFxSR8APidYSnzzAk=";
   };
 
-  cargoHash = "sha256-481TcP58luXVd70VwFbx+5I3ALrtBLDc35vRlNdGYo8=";
+  cargoHash = "sha256-ZdjcRB4oiOuCE7hyf/1LeEebXoS2RHNGo9F1G21Bm2c=";
 
   __structuredAttrs = true;
 
