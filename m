From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] airplay-cli: 0.5.19 -> 0.5.24
Date: Wed, 30 Sep 2026 16:36:28 +0000
Message-ID: <568727.patch.820c44160c46@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/820c44160c46a5db5478dcde45e49deb636744a6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163628.5TRaVQiB1Pdeneq4AIzGwM88bXC-nCIlUwFK2uyntJo@z>

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.19...v0.5.24
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 00f24f578e26..6829765c6f73 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.19";
+  version = "0.5.24";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-hksEH/VRHNColJYqpXHZ3BVHSGUU8fsYtM3zVQAi7PY=";
+    hash = "sha256-5UGnhxK9Xkw5g5EeOubH1R6/uynPlf/dI0eLhi9byaY=";
   };
 
   postPatch = ''
