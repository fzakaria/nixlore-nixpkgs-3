From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: 1.5.6 -> 1.5.7
Date: Tue, 22 Dec 2026 20:54:12 +0000
Message-ID: <606137.patch.3e5d15de05db@nixpkgs.nixlore.dev>
In-Reply-To: <606137@nixpkgs.nixlore.dev>
References: <606137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606137/commits/3e5d15de05dbca06764950827471aaf0a892cbd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index e8628c40fe88..d2a162ae7bf2 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
-  version = "1.5.6";
+  version = "1.5.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dgunzy";
     repo = "flux9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DxIU0HL5t/i0eVn8r7zLxK16zNED0f+YazklqHtNI+w=";
+    hash = "sha256-2WMpKhfsX2Ua+O2ewo27beg7gF6KoqE1wt/UGluzNhQ=";
   };
 
-  cargoHash = "sha256-vuXtgZvu+HkB5rKQKL+/33fI5984+jUhpPyUgBIUxgs=";
+  cargoHash = "sha256-PIxBkVhBZ2Z6v9bGGrSG1CcPb0e0/dXMrXGyHTKQ97Y=";
 
   nativeBuildInputs = [ pkg-config ];
 
