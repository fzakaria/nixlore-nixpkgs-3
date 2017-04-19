From: =?utf-8?q?Frank_B=C3=B6ddeker?= <frank.boeddeker@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-7_x: 7.7.3 -> 7.9.0
Date: Wed, 19 Apr 2017 14:19:51 +0000
Message-ID: <25022.patch.a7b89ea016c0@nixpkgs.nixlore.dev>
In-Reply-To: <25022@nixpkgs.nixlore.dev>
References: <25022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25022/commits/a7b89ea016c0814986280dcfa5e8cefce8a1e08a
X-GitHub-Login: frankbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v7.nix b/pkgs/development/web/nodejs/v7.nix
index b0b0869dce27..2fb61fca0ff7 100644
--- a/pkgs/development/web/nodejs/v7.nix
+++ b/pkgs/development/web/nodejs/v7.nix
@@ -10,11 +10,11 @@ let
   baseName = if enableNpm then "nodejs" else "nodejs-slim";
 in
   stdenv.mkDerivation (nodejs // rec {
-    version = "7.7.3";
+    version = "7.9.0";
     name = "${baseName}-${version}";
     src = fetchurl {
       url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
-      sha256 = "1pqfrvz06nz88jdp1vsrxfy5z0v8yas1c6pkvl45afvl3zqxlhal";
+      sha256 = "0abaz5z0cv7amd6blm4cm91asj30ydf0lq3j0wdg6aa9i15pcsd5";
     };
 
   })
