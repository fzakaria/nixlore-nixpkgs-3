From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jagex-launcher: 0.1.8 -> 0.2.1
Date: Mon, 14 Dec 2026 23:59:43 +0000
Message-ID: <602571.patch.b4b39b4f06c8@nixpkgs.nixlore.dev>
In-Reply-To: <602571@nixpkgs.nixlore.dev>
References: <602571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602571/commits/b4b39b4f06c889e9d96ad011f05022290afef400
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ja/jagex-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix
index 0557aff7721e..1ba5bdef7229 100644
--- a/pkgs/by-name/ja/jagex-launcher/package.nix
+++ b/pkgs/by-name/ja/jagex-launcher/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "jagex-launcher";
-  version = "0.1.8";
+  version = "0.2.1";
 
   src = fetchurl {
     url = "https://rs-launcher-updates.runescape.com/production/linux/x64/releases/${version}/jagex-launcher-beta-linux-x86_64.AppImage";
-    hash = "sha256-86ZSfIIwIvDHrBRIrZClpfUSKBasS3jMDjo/9nORmEs=";
+    hash = "sha256-T/EJk4LAKQk4/tK2vbScLZw0ApsWY+jDeM76a3/L/3g=";
   };
 
   appimageContents = appimageTools.extract {
