From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] url-parser: 2.1.26 -> 2.1.27
Date: Wed, 30 Dec 2026 12:13:12 +0000
Message-ID: <609408.patch.6020892980bf@nixpkgs.nixlore.dev>
In-Reply-To: <609408@nixpkgs.nixlore.dev>
References: <609408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609408/commits/6020892980bfdc4b7ee4c513fb3f7cfc3c63ac4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/url-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/url-parser/package.nix b/pkgs/by-name/ur/url-parser/package.nix
index 11843ec44a5c..e668133517c3 100644
--- a/pkgs/by-name/ur/url-parser/package.nix
+++ b/pkgs/by-name/ur/url-parser/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "url-parser";
-  version = "2.1.26";
+  version = "2.1.27";
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "url-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E9KXXl0RM2NItwTXgfCZkADGBEh+wpgc7vEDt8odghA=";
+    hash = "sha256-NIm3jIxUccE2RU8s4/FvgMNzD/JJ1xtBAoTbgPMVHio=";
   };
 
   vendorHash = "sha256-gD3TWp5XANdnBMQYnsdV/KlESa7OMihGLOrI/A9BQFs=";
