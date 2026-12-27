From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathuraPkgs.zathura_core: 2026.10.23 -> 2026.12.22
Date: Sun, 27 Dec 2026 03:00:44 +0000
Message-ID: <607872.patch.e0b03806a1ed@nixpkgs.nixlore.dev>
In-Reply-To: <607872@nixpkgs.nixlore.dev>
References: <607872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607872/commits/e0b03806a1edfead127740a0a7195e4563490d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 7ec73c86a612..52fd5f8fa4a4 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura";
-  version = "2026.10.23";
+  version = "2026.12.22";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura";
     tag = finalAttrs.version;
-    hash = "sha256-X0hMPUvJ7kzx+fyIibtNOYsk23lOhycRsuAZ+8ZKmA8=";
+    hash = "sha256-FGJEw9Qmbrci1KhFdroE0WwVQxXf16W5D85fGwSfGTw=";
   };
 
   outputs = [
