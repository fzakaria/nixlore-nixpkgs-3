From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] libaom: 3.15.2 -> 3.15.3
Date: Thu, 24 Dec 2026 09:41:55 +0000
Message-ID: <606832.patch.4a4802cf3ef0@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/4a4802cf3ef092b8cce00e3666e7d9331a2c4def
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094155.x89iY1MYN4RmjsqK8PLfu3kUdJBYCtpat2phEUnLT2I@z>

(cherry picked from commit 3afe208b95135a3e30f33755db56003ccd35376e)
---
 pkgs/by-name/li/libaom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 15a5afaaa49f..9dc4871b18c3 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libaom";
-  version = "3.15.2";
+  version = "3.15.3";
 
   src = fetchzip {
     url = "https://aomedia.googlesource.com/aom/+archive/v${finalAttrs.version}.tar.gz";
-    hash = "sha256-RjAg0vm4uPQPiM48pObD6A87HMhBiwyV9CZ3a3qeJCo=";
+    hash = "sha256-W5QP/ZalLyiSOlu1KuQSLas3Xf3/3KF2mxvP+W0+xHI=";
     stripRoot = false;
   };
 
