From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] teamspeak6-client: 6.0.0-beta4.1 -> 6.0.0-beta5
Date: Tue, 08 Dec 2026 15:48:21 +0000
Message-ID: <599389.patch.32c3535c8c26@nixpkgs.nixlore.dev>
In-Reply-To: <599389@nixpkgs.nixlore.dev>
References: <599389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599389/commits/32c3535c8c265601fd8f54ada54612cd91b50f5d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208154821.h_dUy8pKYVCPXsD3Gd9XCvhXmapP20jzd2GjVj_VsSs@z>

(cherry picked from commit 802ae49961608e24466611d27ffe43728d00fba3)
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 3eaafa1a4201..f2fcdcc63353 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta4.1";
+  version = "6.0.0-beta5";
 
   src = fetchurl {
-    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
-    hash = "sha256-7f0VQQLa4Gg7qgXMVfoPYPazPRA9uYeX251j3mHaSLo=";
+    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
+    hash = "sha256-OURyol7pwkGcRKXnGkAcIb/+zy/csn++IXPQ//0YdaQ=";
   };
 
   sourceRoot = ".";
