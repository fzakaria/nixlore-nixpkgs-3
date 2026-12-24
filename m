From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everdo: 1.11.9 -> 1.11.15
Date: Thu, 24 Dec 2026 00:49:33 +0000
Message-ID: <606720.patch.23446c8794da@nixpkgs.nixlore.dev>
In-Reply-To: <606720@nixpkgs.nixlore.dev>
References: <606720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606720/commits/23446c8794daadbbd7a06c190a19673e90928401
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everdo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/everdo/package.nix b/pkgs/by-name/ev/everdo/package.nix
index d3d645cf6388..504a1c1fc8da 100644
--- a/pkgs/by-name/ev/everdo/package.nix
+++ b/pkgs/by-name/ev/everdo/package.nix
@@ -5,10 +5,10 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "everdo";
-  version = "1.11.9";
+  version = "1.11.15";
   src = fetchurl {
     url = "https://downloads.everdo.net/electron/Everdo-${finalAttrs.version}.AppImage";
-    hash = "sha256-67b0gSoVcCIfkFRUL3afgB6eYj5YEuvDTtQgTIwV9S0=";
+    hash = "sha256-ZrIKvUBocpomB3HQOOQcEoIdT7GydxuX0D1rNQ1o0ps=";
   };
 
   extraInstallCommands = ''
