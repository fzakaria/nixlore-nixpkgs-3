From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liquidprompt: 2.2.1 -> 2.3.0
Date: Thu, 24 Dec 2026 16:06:22 +0000
Message-ID: <606964.patch.31c62254f8dc@nixpkgs.nixlore.dev>
In-Reply-To: <606964@nixpkgs.nixlore.dev>
References: <606964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606964/commits/31c62254f8dc36cd872887b500b86ecf1bf4049f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224160622.XAYIwoEIVU_0vgAtuut7sl4gFk1QZDzvbUHxgVHCYIM@z>

Diff: https://github.com/liquidprompt/liquidprompt/compare/v2.2.1...v2.3.0
---
 pkgs/by-name/li/liquidprompt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index 7137d3fa7faa..de0bc15e478c 100644
--- a/pkgs/by-name/li/liquidprompt/package.nix
+++ b/pkgs/by-name/li/liquidprompt/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liquidprompt";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "liquidprompt";
     repo = "liquidprompt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZVzFGe3ItWsN23iyGpxZEN2KtviYKI8x/sDa2MRio/Y=";
+    hash = "sha256-vLGbaYp1AFmM2wlVfeYDzZ4DU37ejNroJkam4mzULpU=";
   };
 
   strictDeps = true;
