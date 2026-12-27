From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trilium-server: 0.108.1 -> 0.109.0
Date: Sun, 27 Dec 2026 04:29:55 +0000
Message-ID: <607909.patch.dd1b95806bdc@nixpkgs.nixlore.dev>
In-Reply-To: <607909@nixpkgs.nixlore.dev>
References: <607909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607909/commits/dd1b95806bdcac4bec7f4b0b17efa0b8b4238013
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index 2a7750ef7e14..42042876777d 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.108.1";
+  version = "0.109.0";
 
   serverSource_x64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-x64.tar.xz";
-  serverSource_x64.hash = "sha256-J23GCw+tWjwrBt5WfHD2BMEmGR8BSCMogNkcYfw+Ac0=";
+  serverSource_x64.hash = "sha256-eCmsviWPf3DOUKv20uI3U55yfKFkYlXr0NxqfT76fM4=";
   serverSource_arm64.url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-Server-v${version}-linux-arm64.tar.xz";
-  serverSource_arm64.hash = "sha256-0oIy0rvCLl5N+MZLek5hAFEg2DioJWVnYVnwmUDDDjg=";
+  serverSource_arm64.hash = "sha256-1jC57xGWasNNuKca+ycVr4rygyBog3RU5xkd2N8OYT8=";
 
   serverSource =
     if stdenv.hostPlatform.isx86_64 then
