From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.10 -> 26.06.12
Date: Wed, 16 Dec 2026 17:45:10 +0000
Message-ID: <603301.patch.19d8418414a4@nixpkgs.nixlore.dev>
In-Reply-To: <603301@nixpkgs.nixlore.dev>
References: <603301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603301/commits/19d8418414a448ab943c144eb92734972345f587
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master moves to the 26.12 major release instead (26.12.1); 26.06.12 is the upstream point release for the 26.06 line
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 1ceab005f7b8..19bff9ee7e16 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.10";
+  version = "26.06.12";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
+    hash = "sha256-e4XJ8WT0X386mEmj9dIbZMq5HbunpR95Lcyq2REiJK0=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used
