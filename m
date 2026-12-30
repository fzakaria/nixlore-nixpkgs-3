From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder-ui: 2.0.4 -> 2.0.6
Date: Wed, 30 Dec 2026 22:43:53 +0000
Message-ID: <609595.patch.b2b309a38e9c@nixpkgs.nixlore.dev>
In-Reply-To: <609595@nixpkgs.nixlore.dev>
References: <609595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609595/commits/b2b309a38e9c49aa80e0825106a570a350871073
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.dec05eba.com/gpu-screen-recorder-ui/log/?h=2.0.6&qt=range&q=2.0.4..2.0.6
Diff: https://git.dec05eba.com/gpu-screen-recorder-ui/diff/?id=2.0.6&id2=2.0.4
---
 pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index 9ae4e672dc57..a30328575e71 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-ui";
-  version = "2.0.4";
+  version = "2.0.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
     tag = finalAttrs.version;
-    hash = "sha256-YOzEkHt+to5WJyoAlVBMhnCKozZTD7BHNiQ73/ctvFw=";
+    hash = "sha256-6XbdOlGuXuvd7+5FDYRgkTV/1m+jAOuzle/mKJxPjnU=";
   };
 
   depsBuildBuild = [ pkg-config ];
