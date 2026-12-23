From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-alloydb-auth-proxy: 1.18.0 -> 1.19.0
Date: Wed, 23 Dec 2026 18:15:59 +0000
Message-ID: <606569.patch.1f0c1dd16e62@nixpkgs.nixlore.dev>
In-Reply-To: <606569@nixpkgs.nixlore.dev>
References: <606569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606569/commits/1f0c1dd16e62fe864456469061b20976d755ecb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-alloydb-auth-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
index c21f09466369..acd86971853d 100644
--- a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
+++ b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "google-alloydb-auth-proxy";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "alloydb-auth-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I2hJRLojlj2pp6C3emD3WtemrMGIBd5XPXVw2dFqDoQ=";
+    hash = "sha256-PGD5fw8I+JUQOPhQoItnEoi9wKt2ZgEjP4ouiVvG7Cw=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-k2W3iQMxLXwNPSRg6DJ8dnS8ni2CJh+XeRlCEcF1Wwk=";
+  vendorHash = "sha256-wseA8P2bI7NGWilZS810/ow1QEihuZu4qbr4OUZwlX8=";
 
   checkFlags = [
     "-short"
