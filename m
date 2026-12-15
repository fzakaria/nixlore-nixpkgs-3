From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.10 -> 26.12
Date: Tue, 15 Dec 2026 16:24:50 +0000
Message-ID: <602840.patch.53aae14337e0@nixpkgs.nixlore.dev>
In-Reply-To: <602840@nixpkgs.nixlore.dev>
References: <602840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602840/commits/53aae14337e03fb3c37b174c186cef8533ca3a8a
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 1ceab005f7b8..5e50b3034d6f 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.10";
+  version = "26.12";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
+    hash = "sha256-gOJCzSY96AlXwfT3TCEHXbFaouo9xkBC+my2gvAgZKw=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used
