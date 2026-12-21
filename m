From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfold: 1.0.7 -> 1.0.8
Date: Mon, 21 Dec 2026 15:26:11 +0000
Message-ID: <605583.patch.34c92550c47d@nixpkgs.nixlore.dev>
In-Reply-To: <605583@nixpkgs.nixlore.dev>
References: <605583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605583/commits/34c92550c47d6f280b9105bf21729f5506701b38
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xapp-project/unfold/compare/1.0.7...1.0.8
---
 pkgs/by-name/un/unfold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
index 717908621383..a31a6d6a8eb5 100644
--- a/pkgs/by-name/un/unfold/package.nix
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unfold";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "unfold";
     tag = finalAttrs.version;
-    hash = "sha256-2cBRARuGCoG/9O9U2v8fA4uSK1ff532TDvr5pkpqtak=";
+    hash = "sha256-aOyC2IhiziF+wQHP2oX3TAno87ZVxoLdGEt8z+En9xg=";
   };
 
   strictDeps = true;
