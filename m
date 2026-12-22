From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauce-connect: 5.5.7 -> 5.5.8
Date: Tue, 22 Dec 2026 20:11:19 +0000
Message-ID: <606104.patch.3bed63c7386b@nixpkgs.nixlore.dev>
In-Reply-To: <606104@nixpkgs.nixlore.dev>
References: <606104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606104/commits/3bed63c7386be00763d61d4be5afb88d89259d5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222201119.sW8Bg9gat5ZYZyktrXcpWJR8-U9ovsZm0-HOBzyWtgI@z>

---
 pkgs/by-name/sa/sauce-connect/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sauce-connect/package.nix b/pkgs/by-name/sa/sauce-connect/package.nix
index caa9fbb5a09b..8bbae0ba0162 100644
--- a/pkgs/by-name/sa/sauce-connect/package.nix
+++ b/pkgs/by-name/sa/sauce-connect/package.nix
@@ -7,21 +7,21 @@
 }:
 stdenv.mkDerivation rec {
   pname = "sauce-connect";
-  version = "5.5.7";
+  version = "5.5.8";
 
   passthru = {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.x86_64.tar.gz";
-        hash = "sha256-nONHHSvgIxInHMNguUTVj/yo/jKsW8K4InSXDmk6Bpg=";
+        hash = "sha256-DXhCgWwoGh/XPvw8aL7IO1wPUuRk2n9zROr35dp8V0M=";
       };
       aarch64-linux = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.aarch64.tar.gz";
-        hash = "sha256-txxE9hZ53CnoPbP8Oi1xA7zf7mjAQRV5fAbpw6yX9fE=";
+        hash = "sha256-y5YerabN2G2vpiVwZRbCuNJ7UX9+Uj1f1tqPoB7aZ4A=";
       };
       aarch64-darwin = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_darwin.all.zip";
-        hash = "sha256-Gd36I2NipLdw/u4Y8Xpk32Jh+1uHpErFXBhbOt0rugw=";
+        hash = "sha256-j2ZT8Scnw3NVrjgw9HdcR4rDjF5p+rEacDAeZKasQCQ=";
       };
     };
     updateScript = ./update.sh;
