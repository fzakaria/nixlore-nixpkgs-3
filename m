From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.10.0 -> 0.12.0
Date: Thu, 17 Dec 2026 14:43:58 +0000
Message-ID: <603799.patch.c644b5cc01d5@nixpkgs.nixlore.dev>
In-Reply-To: <603799@nixpkgs.nixlore.dev>
References: <603799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603799/commits/c644b5cc01d53d05c5f0c40062ca0922926e833a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index 37fb3341c96d..5fa95ff1acdd 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.10.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2DfnMVVILY213NGQnSpvKzacSirJYVUkTbqG9o394J4=";
+    hash = "sha256-NOAmPTqkKMWbYfYLbDgnQOZFoNPjsmpHtPmC2paT3AI=";
   };
 
-  cargoHash = "sha256-+lbKdppw6e2ej7cmOzcllh4JU31TteVLLJAYK0sKRkE=";
+  cargoHash = "sha256-QCMQpb0UZ6SsTcHQX+zLDvbe/74f/0DXwCHGGOsMBbI=";
 
   passthru.updateScript = nix-update-script { };
 
