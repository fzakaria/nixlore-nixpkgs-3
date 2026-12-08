From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] teamspeak6-client: 6.0.0-beta4 -> 6.0.0-beta4.1
Date: Tue, 08 Dec 2026 15:48:20 +0000
Message-ID: <599389.patch.465c948cd777@nixpkgs.nixlore.dev>
In-Reply-To: <599389@nixpkgs.nixlore.dev>
References: <599389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599389/commits/465c948cd777e4b24f6c8ca94352f148c044c9a1
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208154820.4f-EN4kxIYXKXe6bC5Xn5k-1KCX-kC-YhxoeB-BcePI@z>

(cherry picked from commit 11ec9ad32a126ae6946c59928887d4c818c3d160)
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 01aa3ca53f7e..3eaafa1a4201 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta4";
+  version = "6.0.0-beta4.1";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
-    hash = "sha256-tDMECBWmh4QJzyVdvlkQW7Mqu8Mn6JjFiXMJJS45Efg=";
+    hash = "sha256-7f0VQQLa4Gg7qgXMVfoPYPazPRA9uYeX251j3mHaSLo=";
   };
 
   sourceRoot = ".";
