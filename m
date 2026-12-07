From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaccess: 1.12 -> 1.13.1
Date: Mon, 07 Dec 2026 12:45:36 +0000
Message-ID: <598750.patch.7d73c3ebcc85@nixpkgs.nixlore.dev>
In-Reply-To: <598750@nixpkgs.nixlore.dev>
References: <598750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598750/commits/7d73c3ebcc85a3b32f1c312578b44f454facd978
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaccess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index 368ef6011c6d..1b5dcefbc307 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goaccess";
-  version = "1.12";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "allinurl";
     repo = "goaccess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hLabLVnLCCIAuQbzUxiPomLzFXGk65Ea+COdDqPW0pM=";
+    hash = "sha256-s88zi/HFc25dXXP9zcX+jE4PRlS+L0clpyT+2o3zh7I=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
