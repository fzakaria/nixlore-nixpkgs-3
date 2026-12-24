From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson: 1.7.0 -> 1.7.2
Date: Thu, 24 Dec 2026 17:48:23 +0000
Message-ID: <606982.patch.b6b3d78be792@nixpkgs.nixlore.dev>
In-Reply-To: <606982@nixpkgs.nixlore.dev>
References: <606982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606982/commits/b6b3d78be792a551d00462ed0947142e03a6ba61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ej/ejson/package.nix b/pkgs/by-name/ej/ejson/package.nix
index 47a086207455..c253953cfcb1 100644
--- a/pkgs/by-name/ej/ejson/package.nix
+++ b/pkgs/by-name/ej/ejson/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson";
-  version = "1.7.0";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fLpzCVuTLwZ9QHIZpeMtmtmSScn8weD4YJr14epzCzQ=";
+    sha256 = "sha256-jQ9jGEPNE7cXiV/yvag8d4HtP5JK6rhVG1U+3nwoW8k=";
   };
 
   vendorHash = "sha256-JYuEr8bTZ06XnF/9I9XHmYB46F9OIYTjmeGIJ82OAzw=";
