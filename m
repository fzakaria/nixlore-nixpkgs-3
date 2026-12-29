From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] furmark: 2.11.0.4 -> 2.12.0
Date: Tue, 29 Dec 2026 09:15:59 +0000
Message-ID: <608850.patch.23d567b87d2a@nixpkgs.nixlore.dev>
In-Reply-To: <608850@nixpkgs.nixlore.dev>
References: <608850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608850/commits/23d567b87d2ab645ae19fef073081a0a009a2f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/furmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index 4fc041cf1d3a..9e906f6e4de2 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -19,15 +19,15 @@ let
   description = "OpenGL and Vulkan Benchmark and Stress Test";
 
   versions = {
-    "x86_64-linux" = "2.11.0.4";
+    "x86_64-linux" = "2.12.0";
     "aarch64-linux" = "2.11.0.4";
     "i686-linux" = "2.0.16";
   };
 
   sources = {
     "x86_64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2026/fm2/FurMark_2.11.0.4_linux64.7z";
-      hash = "sha256-Jl5uOwblyxMR8/HuuULTR9JhyAmsv02cW4To7UcKHKw=";
+      url = "https://gpumagick.com/downloads/files/2026/fm2/FurMark_2.12.0_linux64.7z";
+      hash = "sha256-+e8bWEHsYVfmjJarUXNf2Xdh+t1CSvwPZh+4JmPzs8g=";
     };
     "aarch64-linux" = {
       url = "https://gpumagick.com/downloads/files/2026/fm2/FurMark_2.11.0.4_arm64.7z";
