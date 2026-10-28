From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hl-log-viewer: 0.36.3 -> 0.36.8
Date: Wed, 28 Oct 2026 00:42:31 +0000
Message-ID: <579866.patch.095fb1b9e527@nixpkgs.nixlore.dev>
In-Reply-To: <579866@nixpkgs.nixlore.dev>
References: <579866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579866/commits/095fb1b9e5275537f5c79d4a616fb838009302ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hl-log-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hl/hl-log-viewer/package.nix b/pkgs/by-name/hl/hl-log-viewer/package.nix
index fd8b3a7a4fd8..3672dec3d958 100644
--- a/pkgs/by-name/hl/hl-log-viewer/package.nix
+++ b/pkgs/by-name/hl/hl-log-viewer/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hl-log-viewer";
-  version = "0.36.3";
+  version = "0.36.8";
 
   src = fetchFromGitHub {
     owner = "pamburus";
     repo = "hl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Azt1jfBZP7N5ZAgdY2Hww6nt5ty2VEKZpaHZDodP/zM=";
+    hash = "sha256-RYlNhTjXOIXRe/QNJ2vwlfr9tTa/jAX1tq0h80X7QHc=";
   };
 
-  cargoHash = "sha256-RXIXoF3z2Zleje1OakHXQxPmNkRcqHjINRZYqMXS8U0=";
+  cargoHash = "sha256-gJ5V4KTf1GfBkEjhJTyvj+PVqY+rKSyVBHkPfRXX3/4=";
 
   nativeBuildInputs = [
     installShellFiles
