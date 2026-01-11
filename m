From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] fcitx5-anthy: 5.1.11 -> 5.1.12
Date: Sun, 11 Jan 2026 05:17:59 +0000
Message-ID: <478929.patch.5540130d4a39@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5540130d4a39f6c3ccacc59d9ee20a958ac49e8c
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-anthy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index 919c6870b0d6..52f427643bbb 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-anthy";
-  version = "5.1.11";
+  version = "5.1.12";
 
   src = fetchurl {
     url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
-    hash = "sha256-nlmhUat8OmE/zhN+09vSeKVu+H9ptsHsKVyDWxl381Y=";
+    hash = "sha256-Cqfm39+VlNzUyFql6CtkqznqXAqlPVdsTi9QELkHr48=";
   };
 
   nativeBuildInputs = [
