From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add myself as a maintainer. (M)
Date: Mon, 24 Jun 2013 11:40:14 +0000
Message-ID: <673.patch.8bf735c98216@nixpkgs.nixlore.dev>
In-Reply-To: <673@nixpkgs.nixlore.dev>
References: <673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/673/commits/8bf735c98216ab44f44c79b73567ab3fc6a5664e
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/development/tools/misc/stm32flash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/stm32flash/default.nix b/pkgs/development/tools/misc/stm32flash/default.nix
index b6986c867663..57ddb253532b 100644
--- a/pkgs/development/tools/misc/stm32flash/default.nix
+++ b/pkgs/development/tools/misc/stm32flash/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation {
     description = "Open source flash program for the STM32 ARM processors using the ST bootloader.";
     homepage = https://code.google.com/p/stm32flash/;
     license = "GPLv2";
+    maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
