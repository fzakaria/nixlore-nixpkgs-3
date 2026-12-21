From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nemo: 6.8.6 -> 6.8.7
Date: Mon, 21 Dec 2026 21:34:29 +0000
Message-ID: <605724.patch.d50e241ba8a4@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/d50e241ba8a465bcfa26f81eb743292ae7483db1
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo/compare/6.8.6...6.8.7
---
 pkgs/by-name/ne/nemo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
index 96f1e7d291cc..8065e51f0432 100644
--- a/pkgs/by-name/ne/nemo/package.nix
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo";
-  version = "6.8.6";
+  version = "6.8.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo";
     rev = finalAttrs.version;
-    hash = "sha256-WqPr6/LVo9NIGmsjvA6HqUqjX+uyBOh+x6arBEFtcbI=";
+    hash = "sha256-0e6f7qWSikL6gILVbsgoqZ9AG2g8nK+EWesY/g8qweg=";
   };
 
   patches = [
