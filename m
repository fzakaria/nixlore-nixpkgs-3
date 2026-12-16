From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigeons: 0.2.5 -> 0.2.6
Date: Wed, 16 Dec 2026 06:39:13 +0000
Message-ID: <603082.patch.ab0d8f5395ae@nixpkgs.nixlore.dev>
In-Reply-To: <603082@nixpkgs.nixlore.dev>
References: <603082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603082/commits/ab0d8f5395ae0d0c6baf2d2f6a48837fc27a6f97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
index de2f1cab51ec..3134e0a7ba64 100644
--- a/pkgs/by-name/pi/pigeons/package.nix
+++ b/pkgs/by-name/pi/pigeons/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pigeons";
-  version = "0.2.5";
+  version = "0.2.6";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "n0-computer";
     repo = "pigeons";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+BMW80hcf3a2PYHyP3OZ9TynMkd5688xS1b6wPZQS5Q=";
+    hash = "sha256-Groiitya3fQa9wyTlQZItAv3zoJzPxql91wtku5C0gA=";
   };
 
-  cargoHash = "sha256-nfyKaeR4qdksNjs6lkP+5oA+pswzFwONrXCMkzUYIK8=";
+  cargoHash = "sha256-FvqWeb6j8yfvI7QYU9mY7wr07uCIHQI2LyIk/ElB24w=";
 
   preCheck = ''
     export HOME="$NIX_BUILD_TOP"
