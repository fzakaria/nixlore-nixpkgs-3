From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-bilibili-stream: 2.1.6 -> 2.2.0
Date: Sun, 20 Dec 2026 09:46:22 +0000
Message-ID: <605011.patch.206941990cfa@nixpkgs.nixlore.dev>
In-Reply-To: <605011@nixpkgs.nixlore.dev>
References: <605011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605011/commits/206941990cfa0a040463d8a57789bffeecd501d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-bilibili-stream/package.nix                   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-bilibili-stream/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-bilibili-stream/package.nix
index 0bc62e19d8a8..7fad8b1781d9 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-bilibili-stream/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-bilibili-stream/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-bilibili-stream";
-  version = "2.1.6";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "Zarosmm";
     repo = "obs-bilibili-stream";
     tag = finalAttrs.version;
-    hash = "sha256-WcoAqlBq45y3M4krx5hFeuNCxI88GsP287RBHmzEp5E=";
+    hash = "sha256-8+cmkggBQ+yiiFOvFmzOo3L8Yiy8uJ7ZZJSLb1iHOqQ=";
   };
 
   strictDeps = true;
