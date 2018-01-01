From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] opengrok: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:13:08 +0000
Message-ID: <33263.patch.d57cb2c2d27b@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/d57cb2c2d27b06668f8fcaa44c6e69d0e14b3e46
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://opengrok.github.io/OpenGrok/" is a permanent redirect to
> "https://opengrok.github.io/OpenGrok/" and should be updated

(Commit automatically made using repology-autofixer)
---
 pkgs/development/tools/misc/opengrok/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/opengrok/default.nix b/pkgs/development/tools/misc/opengrok/default.nix
index c2268ba8da20..cdfa51d6f2bd 100644
--- a/pkgs/development/tools/misc/opengrok/default.nix
+++ b/pkgs/development/tools/misc/opengrok/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Source code search and cross reference engine";
-    homepage = http://opengrok.github.io/OpenGrok/;
+    homepage = https://opengrok.github.io/OpenGrok/;
     license = licenses.cddl;
     maintainers = [ maintainers.lethalman ];
   };
