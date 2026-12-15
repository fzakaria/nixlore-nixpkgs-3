From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.10 -> 26.06.11
Date: Tue, 15 Dec 2026 16:24:53 +0000
Message-ID: <602841.patch.3811e65014b0@nixpkgs.nixlore.dev>
In-Reply-To: <602841@nixpkgs.nixlore.dev>
References: <602841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602841/commits/3811e65014b00d6220d70d6b46cc33fd2aeaf709
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master moves to the 26.12 major release instead (#602840); 26.06.11 is the upstream security release for the 26.06 line
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 1ceab005f7b8..9b0b43af2dc2 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.10";
+  version = "26.06.11";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
+    hash = "sha256-lXz8+6KgMEdL4Hc46MTR0WIJUVa/F2pimfOB+3Mdd8E=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used
