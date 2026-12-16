From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.13.0 -> 1.14.0
Date: Wed, 16 Dec 2026 21:32:28 +0000
Message-ID: <603418.patch.d5a9974fddb4@nixpkgs.nixlore.dev>
In-Reply-To: <603418@nixpkgs.nixlore.dev>
References: <603418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603418/commits/d5a9974fddb4094d08c7e3773bcb6bbad7019fa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index 0a8143bff2fb..7255ffa7b432 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapAppImage (finalAttrs: {
   pname = "bazecor";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchurl {
     url = "https://github.com/Dygmalab/Bazecor/releases/download/v${finalAttrs.version}/Bazecor-${finalAttrs.version}-x64.AppImage";
-    hash = "sha256-Iuar6Uv6gfQh4m/wtYJszP7lmP3ZJXLm+LgCJJjs5i8=";
+    hash = "sha256-h/exwZFl/v2sxRlF/gmvQAKol+EioUgwsnKWH9kP7Dc=";
   };
 
   contents = appimageTools.extract {
