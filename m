From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update instructions to prefetch proprietary executable
Date: Wed, 05 Dec 2018 12:03:46 +0000
Message-ID: <51564.patch.3da4e84bb63f@nixpkgs.nixlore.dev>
In-Reply-To: <51564@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564/commits/3da4e84bb63f3201b045502261a67dc6edcb84c4
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/javafx-scene-builder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/javafx-scene-builder/default.nix b/pkgs/applications/editors/javafx-scene-builder/default.nix
index b15fb834a617..0d7a644f8e43 100644
--- a/pkgs/applications/editors/javafx-scene-builder/default.nix
+++ b/pkgs/applications/editors/javafx-scene-builder/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       SceneBuilder cannot be downloaded without license acception.
       1. Download a copy from https://www.oracle.com/technetwork/java/javase/downloads/javafxscenebuilder-1x-archive-2199384.html
       2. In a shell, execute:
-         nix-prefetch-url file:///path/to/Xcode_7.2.dmg
+         nix-prefetch-url file:///path/to/javafx_scenebuilder-2_0-linux-x64.tar.gz
      '';
   };
 
