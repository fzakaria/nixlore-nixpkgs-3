From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc-im: 0.8.5 -> 0.8.6
Date: Tue, 29 Dec 2026 20:03:12 +0000
Message-ID: <609083.patch.b7c02da255d7@nixpkgs.nixlore.dev>
In-Reply-To: <609083@nixpkgs.nixlore.dev>
References: <609083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609083/commits/b7c02da255d7a78099dfeb9631fc81b7f7db8050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc-im/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc-im/package.nix b/pkgs/by-name/sc/sc-im/package.nix
index cbfc5c281ea0..15141e57e3a0 100644
--- a/pkgs/by-name/sc/sc-im/package.nix
+++ b/pkgs/by-name/sc/sc-im/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sc-im";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "andmarti1424";
     repo = "sc-im";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-V2XwzZwn+plMxQuTCYxbeTaqdud69z77oMDDDi+7Jw0=";
+    sha256 = "sha256-mFJV5iUGM+6FJQ3YS8mpOEb7r5w6lNQ+zUH+J45Tc3s=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
