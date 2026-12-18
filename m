From: "Ray" <30580339+uigleki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/92] kdePackages.qtutilities: fix patch hash
Date: Fri, 18 Dec 2026 20:43:07 +0000
Message-ID: <604396.patch.9b42fd72d116@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/9b42fd72d116271780dd32540fd5a177d620c040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 2b3ceb1f11712488753f8266989e273b0cf7fb44)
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
 
