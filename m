From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-multi-rtmp: 0.7.4.5 -> 0.8.0.0
Date: Sun, 20 Dec 2026 00:55:11 +0000
Message-ID: <604874.patch.8de8f4b9afcc@nixpkgs.nixlore.dev>
In-Reply-To: <604874@nixpkgs.nixlore.dev>
References: <604874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604874/commits/8de8f4b9afcc68e99e5a52c66b83ddd25414959e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio-plugin-set/plugins/obs-multi-rtmp/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-multi-rtmp/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-multi-rtmp/package.nix
index 7dc9ded73eef..fcd97d751d7f 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-multi-rtmp/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-multi-rtmp";
-  version = "0.7.4.5";
+  version = "0.8.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sorayuki";
     repo = "obs-multi-rtmp";
     tag = finalAttrs.version;
-    hash = "sha256-A0hhbdfpCZZedXt6pWOGA3h2TdpzYccm8do7OgAe2vY=";
+    hash = "sha256-E4bmLyUmUCmHHeoHzTrqEn7umb1OIEjkzhYitw1kqHc=";
   };
 
   nativeBuildInputs = [ cmake ];
