From: "Alexander Batischev" <eual.jp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paratype-pt-sane: s/sane/sans/
Date: Sun, 22 Jan 2017 12:47:01 +0000
Message-ID: <22029.patch.733365b22f53@nixpkgs.nixlore.dev>
In-Reply-To: <22029@nixpkgs.nixlore.dev>
References: <22029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22029/commits/733365b22f5351494ae1fc5fd8e708ddf4890c6d
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/paratype-pt/sans.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/paratype-pt/sans.nix b/pkgs/data/fonts/paratype-pt/sans.nix
index 2958611e474b..fe9d30854708 100644
--- a/pkgs/data/fonts/paratype-pt/sans.nix
+++ b/pkgs/data/fonts/paratype-pt/sans.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "paratype-pt-sane";
+  name = "paratype-pt-sans";
 
   src = fetchurl rec {
     url = "http://www.paratype.ru/uni/public/PTSans.zip";
