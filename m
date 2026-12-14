From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson2env: 2.0.10 -> 2.1.1
Date: Mon, 14 Dec 2026 16:34:23 +0000
Message-ID: <602387.patch.eb2ed24f8ec3@nixpkgs.nixlore.dev>
In-Reply-To: <602387@nixpkgs.nixlore.dev>
References: <602387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602387/commits/eb2ed24f8ec3a77376664b036cb10aa2aa4bc951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson2env/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejson2env/package.nix b/pkgs/by-name/ej/ejson2env/package.nix
index a505aa436705..2bd25d92e5e6 100644
--- a/pkgs/by-name/ej/ejson2env/package.nix
+++ b/pkgs/by-name/ej/ejson2env/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson2env";
-  version = "2.0.10";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson2env";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-I6G8qeelFni2wzBRLXPdx2M5pNjzgRrDUoM1O1e4d5E=";
+    sha256 = "sha256-5lYFXS67IgSZXykEGrf0l0Rb3UxQEjPaCxn35gBmx4Y=";
   };
 
-  vendorHash = "sha256-D10uyFIN/gMOIri2Z0FjQiqoW9hBdEOTOzA1JxMCG6M=";
+  vendorHash = "sha256-7btFTubusvtR//L+JqSqswkEJ6LQm6QMWhyFXb3GurI=";
 
   ldflags = [
     "-s"
