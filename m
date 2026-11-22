From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] bluemap: 5.29 -> 5.31
Date: Sun, 22 Nov 2026 08:01:32 +0000
Message-ID: <591631.patch.fc6a52d70702@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/fc6a52d7070245bc9ddc8cc2ae25ed1d8600adf4
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluemap/package.nix b/pkgs/by-name/bl/bluemap/package.nix
index d238cc989cdf..1d4242cec4b4 100644
--- a/pkgs/by-name/bl/bluemap/package.nix
+++ b/pkgs/by-name/bl/bluemap/package.nix
@@ -10,11 +10,11 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "bluemap";
-  version = "5.29";
+  version = "5.31";
 
   src = fetchurl {
     url = "https://github.com/BlueMap-Minecraft/BlueMap/releases/download/v${version}/BlueMap-${version}-cli.jar";
-    hash = "sha256-6DB2f6Y2S1K5MQ+1mFCOvefuxevoNgqYniQNmRr4mjo=";
+    hash = "sha256-6arg+9WKtznh5OHz+A/SYDTUnqXoB+3fVibL4UZR+mc=";
   };
 
   dontUnpack = true;
