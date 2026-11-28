From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: 0.7.10 -> 0.7.12
Date: Sat, 28 Nov 2026 01:52:19 +0000
Message-ID: <594422.patch.f306013d0785@nixpkgs.nixlore.dev>
In-Reply-To: <594422@nixpkgs.nixlore.dev>
References: <594422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594422/commits/f306013d078542fee0fbce6328f80e83f4253b7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxus-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 10315e014c99..93cf0175dea8 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -19,15 +19,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dioxus-cli";
-  version = "0.7.10";
+  version = "0.7.12";
 
   src = fetchCrate {
     pname = "dioxus-cli";
     version = finalAttrs.version;
-    hash = "sha256-kPzo5zRSVs46SjiDRKpKxca8kPcWUgqc/LMKQsk0sC8=";
+    hash = "sha256-jROXvcEN/aw0g1CIAadLlyCFiIHoyzbisH0S+M27maU=";
   };
 
-  cargoHash = "sha256-cvBVIkIqBjXFifYNpL2DqZpQcBaX/59Xw0ZJKUvUcIs=";
+  cargoHash = "sha256-HdfqeGDU0v5RrWJ7wffV42agyywo0XTB61YrtehrxIg=";
   buildFeatures = [
     "no-downloads"
   ]
