From: "steve winston" <stevewinston222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cisco-packet-tracer_9: 9.0.1 -> 9.2.0
Date: Wed, 23 Dec 2026 15:32:27 +0000
Message-ID: <606515.patch.b36963514bc7@nixpkgs.nixlore.dev>
In-Reply-To: <606515@nixpkgs.nixlore.dev>
References: <606515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606515/commits/b36963514bc7e6e0992507637f1fffc5c3c7c469
X-GitHub-Login: SteveWinst10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223153227.IW2JgEGHQJsM_8-X80omHa9iLtMhgvBjTb_HcBhqX_c@z>

---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index ffd0690e87c3..5713588877b5 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -6,7 +6,7 @@
   libxkbfile,
   requireFile,
   stdenvNoCC,
-  version ? "9.0.1",
+  version ? "9.2.0",
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
@@ -20,9 +20,9 @@ appimageTools.wrapType2 (finalAttrs: {
     src =
       let
         sources = {
-          "9.0.1" = {
-            name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
-            hash = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
+          "9.2.0" = {
+            name = "CiscoPacketTracer_920_Ubuntu_64bit.deb";
+            hash = "sha256-vAr2GLLZC164n7FGFi70WE8IvsdP1j7V6nCouh+dkB0=";
           };
         };
       in
