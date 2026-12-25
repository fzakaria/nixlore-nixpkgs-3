From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] age-plugin-fido2prf: 0.3.1 -> 0.4.0
Date: Fri, 25 Dec 2026 15:54:28 +0000
Message-ID: <607269.patch.9c7d9026d38b@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/9c7d9026d38bf64d346da450f91e4356810cc236
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-fido2prf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
index d2c9428f6b81..7f2a82f73e78 100644
--- a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "age-plugin-fido2prf";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "typage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vwE4u7xMHe0pGY/18ZbIAnoMyFyWlIbVbpQH4ZIbgZ8=";
+    hash = "sha256-+upzVSV4zQzYhBiMcFtPnrPNgb543m9nUNYJfkCJjec=";
   };
 
   srcRoot = "${finalAttrs.src}/fido2prf/cmd/age-plugin-fido2prf";
-  vendorHash = "sha256-XrgZBvNyVUhKJ87vfd9aZh6aW+JifJWUu/ggNQZKwo0=";
+  vendorHash = "sha256-MDfbGj+bOLgy28MZtvb+Q6shzy19K2kDE0/GSWLwDtY=";
 
   ldflags = [
     "-s"
