From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ompl: 2.0.2 -> 2.0.3
Date: Tue, 15 Dec 2026 14:59:37 +0000
Message-ID: <602804.patch.ac01b3a22a23@nixpkgs.nixlore.dev>
In-Reply-To: <602804@nixpkgs.nixlore.dev>
References: <602804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602804/commits/ac01b3a22a232d23ddb7e0db7d520aa25b4e2d40
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/ompl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/ompl/package.nix b/pkgs/by-name/om/ompl/package.nix
index 8285aa86aa63..e6afdaba7f93 100644
--- a/pkgs/by-name/om/ompl/package.nix
+++ b/pkgs/by-name/om/ompl/package.nix
@@ -18,7 +18,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ompl";
-  version = "2.0.2";
+  version = "2.0.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ompl";
     repo = "ompl";
     tag = finalAttrs.version;
-    hash = "sha256-tG+XXbAlehdOTgRM5prlL+9TJlkav2YMEXLQ0ZSbzjo=";
+    hash = "sha256-nTG3rFQeJxbkE1uJsCJHDLdQf7b1CDQXZJW0bANhoP0=";
   };
 
   nativeBuildInputs = [
