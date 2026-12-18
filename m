From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imlib2Full: 1.12.7 -> 1.13.0
Date: Fri, 18 Dec 2026 12:48:36 +0000
Message-ID: <604199.patch.0685ec424fa0@nixpkgs.nixlore.dev>
In-Reply-To: <604199@nixpkgs.nixlore.dev>
References: <604199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604199/commits/0685ec424fa0abf67a59b9bd2cc2535e7d5c529d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imlib2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imlib2/package.nix b/pkgs/by-name/im/imlib2/package.nix
index e6b46cbfa541..29565c289d54 100644
--- a/pkgs/by-name/im/imlib2/package.nix
+++ b/pkgs/by-name/im/imlib2/package.nix
@@ -44,11 +44,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "imlib2";
-  version = "1.12.7";
+  version = "1.13.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/enlightenment/imlib2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1x7lNRzBkU+wGWgSPQ3PJ2dA5a9WYpQ6xHrmDK+k0Ts=";
+    hash = "sha256-l9BsZPV23ooot+HteN4PfRHsJNsYI/GgOYs0lRX/chY=";
   };
 
   buildInputs = [
