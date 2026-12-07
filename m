From: "Ray" <30580339+uigleki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] kdePackages.qtutilities: fix patch hash
Date: Mon, 07 Dec 2026 12:51:37 +0000
Message-ID: <598753.patch.f9f17c014632@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/f9f17c014632355a85022791a4e3c04fd3421cda
X-GitHub-Login: Guelakais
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
 
