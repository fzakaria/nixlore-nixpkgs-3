From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-vertical-canvas: 1.6.8 -> 1.6.9
Date: Mon, 14 Dec 2026 20:58:06 +0000
Message-ID: <602485.patch.a3377759c465@nixpkgs.nixlore.dev>
In-Reply-To: <602485@nixpkgs.nixlore.dev>
References: <602485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602485/commits/a3377759c4651ba8e0a6635904f0949ef0ccc10a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-vertical-canvas/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
index 295c663826a4..ba9d41fbee6f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-vertical-canvas";
-  version = "1.6.8";
+  version = "1.6.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Aitum";
     repo = "obs-vertical-canvas";
     tag = finalAttrs.version;
-    hash = "sha256-GwKlckNMwuC9SZq3JzuPXtVEaOp5FMqT+IupyJt6w7w=";
+    hash = "sha256-R3DszYqqAntQpIbKx7Iojw7RC62cbUvAgzdBq1DWf2s=";
   };
 
   nativeBuildInputs = [ cmake ];
