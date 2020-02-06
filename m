From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/rgp/default.nix
Date: Thu, 06 Feb 2020 13:19:14 +0000
Message-ID: <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
In-Reply-To: <79343@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343/commits/e275ae1d93986f9f6e20afc2a6f62e162a7ab2c1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rgp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index bf107615ae98..dea0512b7d6b 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -15,7 +15,6 @@
 , qtbase
 , zlib
 }:
-with lib;
 
 stdenv.mkDerivation rec {
   pname = "rgp";
