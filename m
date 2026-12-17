From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: 0.10.0 -> 0.12.2
Date: Thu, 17 Dec 2026 14:43:58 +0000
Message-ID: <603799.patch.db1c88c85b42@nixpkgs.nixlore.dev>
In-Reply-To: <603799@nixpkgs.nixlore.dev>
References: <603799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603799/commits/db1c88c85b42fe20028e4f4749cfcb54e4d732da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impacket-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
index 37fb3341c96d..3355a880a414 100644
--- a/pkgs/by-name/im/impacket-rs/package.nix
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impacket-rs";
-  version = "0.10.0";
+  version = "0.12.2";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nestho";
     repo = "impacket-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2DfnMVVILY213NGQnSpvKzacSirJYVUkTbqG9o394J4=";
+    hash = "sha256-HYFeSnNGkHRUjOroKHRyXHstvo+F5Km7xwqIk0MmJJo=";
   };
 
-  cargoHash = "sha256-+lbKdppw6e2ej7cmOzcllh4JU31TteVLLJAYK0sKRkE=";
+  cargoHash = "sha256-QCMQpb0UZ6SsTcHQX+zLDvbe/74f/0DXwCHGGOsMBbI=";
 
   passthru.updateScript = nix-update-script { };
 
