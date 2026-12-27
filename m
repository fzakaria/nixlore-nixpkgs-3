From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: 1.0.2 -> 1.1.0
Date: Sun, 27 Dec 2026 17:11:42 +0000
Message-ID: <608131.patch.daa569406643@nixpkgs.nixlore.dev>
In-Reply-To: <608131@nixpkgs.nixlore.dev>
References: <608131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608131/commits/daa5694066430225873c20c80ac9aad738f6a0d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
index bc4abb490ace..6118b8d8aa92 100644
--- a/pkgs/by-name/ne/netwatch/package.nix
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netwatch-tui";
-  version = "1.0.2";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "matthart1983";
     repo = "netwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5rJCKGJcEJgxyuA20vEWSGg1z24tA1Oy2Oag/ahKv/4=";
+    hash = "sha256-u+0SI7gAa0bgKBYxDA4o5SxTueJ8W4+yVlQQK7vXuaY=";
   };
 
-  cargoHash = "sha256-DJjO8T6KtgfVufYuiuHoGw55SKrn9L+GjbJlegSKOnE=";
+  cargoHash = "sha256-VSXLfibWR8qdWuUW0esDB3G2WP4LYhe/b3GYkN4uS3k=";
 
   nativeBuildInputs = [ pkg-config ];
 
