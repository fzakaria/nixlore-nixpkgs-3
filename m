From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] trilium-server: 0.108.1 -> 0.109.0
Date: Fri, 01 Jan 2027 09:53:35 +0000
Message-ID: <610097.patch.38e5b5ca9f67@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/38e5b5ca9f67425766d062c9aa53644c09ca1154
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd1b95806bdcac4bec7f4b0b17efa0b8b4238013)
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
