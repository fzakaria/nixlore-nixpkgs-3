From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] kdePackages.fcitx5-unikey: 5.1.12 -> 5.1.13
Date: Sun, 11 Jan 2026 05:17:55 +0000
Message-ID: <478929.patch.f8aa5a154d67@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/f8aa5a154d679b38aec18a7eeea28b649ab5bb3c
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
index 61a345394ed1..64b8337b55ab 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-unikey";
-  version = "5.1.12";
+  version = "5.1.13";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-unikey";
     rev = version;
-    hash = "sha256-lZRmjtByg8SrO70EdssGtSQhod9byWi1e5a7WjgIdiI=";
+    hash = "sha256-ywqUpTwxxLcZHmUHpeXbTcd+5WRleTb4aVW/NPVTvfQ=";
   };
 
   nativeBuildInputs = [
