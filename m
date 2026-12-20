From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-nerdy: 0.0.9 -> 0.0.10
Date: Sun, 20 Dec 2026 00:53:10 +0000
Message-ID: <604873.patch.13876db57ab4@nixpkgs.nixlore.dev>
In-Reply-To: <604873@nixpkgs.nixlore.dev>
References: <604873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604873/commits/13876db57ab4b26d86755db3729dfb07728c057a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-nerdy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
index 9bdeb19cc387..739d93c1a7b6 100644
--- a/pkgs/by-name/ro/rofi-nerdy/package.nix
+++ b/pkgs/by-name/ro/rofi-nerdy/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rofi-nerdy";
-  version = "0.0.9";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "rofi-nerdy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FxMRUE4OKF0e1gNVFuEIGCbV83tUVj4ZNZFCjFqNb64=";
+    hash = "sha256-VZmUbE4F1zO9IQLPbwWqdgvVlCkFQQW+rOeAsaBgUzU=";
   };
 
-  cargoHash = "sha256-z7pfVLlOZFKxoqk87cHFd//DOArCvTpPK83UmJwmdtw=";
+  cargoHash = "sha256-1hmI/f46Hi0xyXHLw9swUU1MFS1e4dQ2Jfx5RPnPZ/8=";
 
   nativeBuildInputs = [ pkg-config ];
 
