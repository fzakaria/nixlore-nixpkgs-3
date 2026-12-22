From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 4.4.5 -> 4.4.6
Date: Tue, 22 Dec 2026 11:26:02 +0000
Message-ID: <605955.patch.ce8b98b11cce@nixpkgs.nixlore.dev>
In-Reply-To: <605955@nixpkgs.nixlore.dev>
References: <605955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605955/commits/ce8b98b11cce446df383e10e3c6f270f5e102031
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/ravachol/kew/releases/tag/v4.4.6
Diff: https://codeberg.org/ravachol/kew/compare/v4.4.5...v4.4.6
---
 pkgs/by-name/ke/kew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 7849423c8c8b..a2b5bb405cc4 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
-  version = "4.4.5";
+  version = "4.4.6";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wLZb1/oASfdtamFhUqs9WgmLTStGdpXuGLw0f1TCkAA=";
+    hash = "sha256-KbDn3YJMnaAL+d0wxUBXDvK7QlUyJ2fm8/dYDjIIgj8=";
   };
 
   postPatch = ''
