From: "TyceHerrman" <22066434+TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softnet: 0.21.1 -> 0.26.0
Date: Mon, 21 Dec 2026 20:23:56 +0000
Message-ID: <605694.patch.e0263ac03cd0@nixpkgs.nixlore.dev>
In-Reply-To: <605694@nixpkgs.nixlore.dev>
References: <605694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605694/commits/e0263ac03cd07e24414a22d0601c014f3de3209c
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/softnet/compare/0.21.1...0.26.0
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/so/softnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/softnet/package.nix b/pkgs/by-name/so/softnet/package.nix
index afbb3f1258ca..8f7ed1984cd7 100644
--- a/pkgs/by-name/so/softnet/package.nix
+++ b/pkgs/by-name/so/softnet/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "softnet";
-  version = "0.21.1";
+  version = "0.26.0";
 
   src = fetchurl {
     url = "https://github.com/openai/softnet/releases/download/${finalAttrs.version}/softnet.tar.gz";
-    hash = "sha256-vhxz1Hxbn/26Ie++Zbi2QLnUYlCt5YisSVDbziQRq6Y=";
+    hash = "sha256-hGl1n5zfqrpSoVC2KYd5hRKTCEYXArwHTDrXcng324I=";
   };
   sourceRoot = ".";
 
