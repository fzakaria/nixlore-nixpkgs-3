From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yeswiki: 4.6.7 -> 4.8.2
Date: Wed, 23 Dec 2026 17:28:38 +0000
Message-ID: <606549.patch.1b352b5ef232@nixpkgs.nixlore.dev>
In-Reply-To: <606549@nixpkgs.nixlore.dev>
References: <606549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606549/commits/1b352b5ef2321e9436228c6879a11f783e85bd93
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223172838.qgFUVZod45Qu6RDgPKqFhqO6ddR3Eo4UKTcgL1uI18c@z>

Diff: https://github.com/YesWiki/yeswiki/compare/v4.6.7...v4.8.2
---
 pkgs/by-name/ye/yeswiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 813917440606..3179f40b2aaf 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yeswiki";
-  version = "4.6.7";
+  version = "4.8.2";
 
   # The release archive contains the bundled PHP and JavaScript dependencies.
   src = fetchurl {
     url = "https://github.com/YesWiki/yeswiki/releases/download/v${finalAttrs.version}/yeswiki-v${finalAttrs.version}.zip";
-    hash = "sha256-QgF08amdCh4q3E3/wat4e/KhIWMtBTkFJzT3p5m61FU=";
+    hash = "sha256-fjmPFhNrbGnz2DKWr4NjZ1dYtT67CTrVgwJzNYOVXyI=";
   };
 
   nativeBuildInputs = [
