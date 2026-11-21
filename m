From: "Ray" <30580339+uigleki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] kdePackages.qtutilities: fix patch hash
Date: Sat, 21 Nov 2026 12:32:21 +0000
Message-ID: <591265.patch.2b3ceb1f1171@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2b3ceb1f11712488753f8266989e273b0cf7fb44
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/libraries/qtutilities/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
index 59811d7e20b0..24f7a1832bc0 100644
--- a/pkgs/development/libraries/qtutilities/default.nix
+++ b/pkgs/development/libraries/qtutilities/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "fix-quick-controls-style-module-name.patch";
       url = "https://github.com/Martchus/qtutilities/commit/4ab34adf6d8ab95cce2c49bf4ee3478eb9981fae.diff";
-      hash = "sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=";
+      hash = "sha256-Sk1ecwlQ69jtEO1rU3oUD9qK2YQ/rPCKzpUg7iROrsk=";
     })
   ];
 
