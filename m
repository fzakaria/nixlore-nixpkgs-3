From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-camo: 2.7.7 -> 3.4
Date: Sat, 24 Oct 2026 21:43:34 +0000
Message-ID: <578524.patch.6d115a2f5952@nixpkgs.nixlore.dev>
In-Reply-To: <578524@nixpkgs.nixlore.dev>
References: <578524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578524/commits/6d115a2f59523596eb6df141114011aeeb5b5c26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-camo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index 372064214336..530cc986f192 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module rec {
   pname = "go-camo";
-  version = "2.7.7";
+  version = "3.4";
 
   src = fetchFromGitHub {
     owner = "cactus";
     repo = "go-camo";
     tag = "v${version}";
-    hash = "sha256-dDQ+xupAeug9OxftnwhYjcrgIU+knCM9+g38ytoiKF8=";
+    hash = "sha256-q625YovInAzf+wK9tujqdEI8+1kgpMEPCtjWm3n21wY=";
   };
 
-  vendorHash = "sha256-KaFVHE5uXnCmYqHt4wgLZKphzDhj+QHQx03jV6+EEwk=";
+  vendorHash = null;
 
   __darwinAllowLocalNetworking = true;
 
