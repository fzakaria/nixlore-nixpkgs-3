From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pirate-radio-launcher: 0.14.0 -> 0.15.0
Date: Fri, 01 Jan 2027 21:13:52 +0000
Message-ID: <610297.patch.c8cbc2c1b263@nixpkgs.nixlore.dev>
In-Reply-To: <610297@nixpkgs.nixlore.dev>
References: <610297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610297/commits/c8cbc2c1b263d74d073d42130b6828b8a55db466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pirate-radio-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
index c771216bd715..4ba170c7e523 100644
--- a/pkgs/by-name/pi/pirate-radio-launcher/package.nix
+++ b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pirate-radio-launcher";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchurl {
     url = "https://github.com/KnockoutCity-Pirate-Radio/PirateRadio-Artifacts/releases/download/launcher-v${finalAttrs.version}/Pirate.Radio.Launcher_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-LVQEhQQtiuBvAfXI+PxktREXhIcY79ui7wCoBp+571s=";
+    hash = "sha256-8uVEbd2+v2+WNntlwLVEHw+e+dDDKxpcFmxx4bZZbwI=";
   };
 
   nativeBuildInputs = [
