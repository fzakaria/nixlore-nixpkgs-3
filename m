From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starc: 0.8.4 -> 0.8.5
Date: Thu, 31 Dec 2026 14:05:52 +0000
Message-ID: <609840.patch.4cf7994886e5@nixpkgs.nixlore.dev>
In-Reply-To: <609840@nixpkgs.nixlore.dev>
References: <609840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609840/commits/4cf7994886e5099a2b0d3d6f5607c3042d418650
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starc/package.nix b/pkgs/by-name/st/starc/package.nix
index 4281901ab429..8050da94eee4 100644
--- a/pkgs/by-name/st/starc/package.nix
+++ b/pkgs/by-name/st/starc/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "starc";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchurl {
     url = "https://github.com/story-apps/starc/releases/download/v${finalAttrs.version}/starc-setup.AppImage";
-    hash = "sha256-rR9RczU+HvwD7wld19/O0KR1XaWpEyNZQBwsz42f1sk=";
+    hash = "sha256-y8SgHav3Vwzc74/9XzlZIGxIOGJM1sI7MwfHQKJWcqQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
