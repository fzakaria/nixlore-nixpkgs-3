From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] fcitx5-gtk: 5.1.7 -> 5.1.8
Date: Sun, 11 Jan 2026 05:17:53 +0000
Message-ID: <478929.patch.7d4efd6588f3@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/7d4efd6588f3729d8782617ec69670ae976d809d
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-gtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-gtk/package.nix b/pkgs/by-name/fc/fcitx5-gtk/package.nix
index 1c51d18be6c4..b24c09f26d3e 100644
--- a/pkgs/by-name/fc/fcitx5-gtk/package.nix
+++ b/pkgs/by-name/fc/fcitx5-gtk/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-gtk";
-  version = "5.1.7";
+  version = "5.1.8";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-ddXMkk1pQhFCOSzDbRWi/VDWtxqqKhMM4AnVFBGCOyA=";
+    hash = "sha256-lgTP+Gq1Qkb5ZIFPenn0isAcqOY6pKidC+J5eTd9YkY=";
   };
 
   outputs = [
