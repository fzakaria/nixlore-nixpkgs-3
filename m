From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/80] clightning: 26.12 -> 26.12.1
Date: Wed, 16 Dec 2026 21:30:22 +0000
Message-ID: <603416.patch.d6de1b43e45c@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/d6de1b43e45c30b1d51ba618b3f34e43b099e38c
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 5e50b3034d6f..82fc6087eef2 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.12";
+  version = "26.12.1";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-gOJCzSY96AlXwfT3TCEHXbFaouo9xkBC+my2gvAgZKw=";
+    hash = "sha256-Pm5bFAoA3N/o+WZVAdW7EQTR47jXAoN7XuiZ7k94aDA=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used
