From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-olm: 1.10.2 -> 1.11.2
Date: Tue, 08 Dec 2026 00:36:14 +0000
Message-ID: <599030.patch.3f0a87187b85@nixpkgs.nixlore.dev>
In-Reply-To: <599030@nixpkgs.nixlore.dev>
References: <599030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599030/commits/3f0a87187b854df451ae8a65efe1771a64a98671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-olm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
index 970518528ba8..8cdcf7f88239 100644
--- a/pkgs/by-name/fo/fosrl-olm/package.nix
+++ b/pkgs/by-name/fo/fosrl-olm/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "olm";
-  version = "1.10.2";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "olm";
     tag = finalAttrs.version;
-    hash = "sha256-Ggf0OJc0NECrWELIQqROEBfwINxNGVfXqeJya5js1Fc=";
+    hash = "sha256-8TtnB9rPP/1123Syh9jdox8OWhYsQd17OsH88YtXtWY=";
   };
 
-  vendorHash = "sha256-Ep4aowzqaD9vZ9rObXZEtUSWpuzxEyonlOC8p8g5HhY=";
+  vendorHash = "sha256-ARhRTEdf+Cj9uOsf7Gk4Fin2r+xFeGrw1N9ujInrNZg=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
