From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clonehero: 1.1.0.6161 -> 1.1.0.6169
Date: Fri, 18 Dec 2026 05:21:42 +0000
Message-ID: <604068.patch.51ac833a210e@nixpkgs.nixlore.dev>
In-Reply-To: <604068@nixpkgs.nixlore.dev>
References: <604068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604068/commits/51ac833a210e562b7383a838775f3630468527d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clonehero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 32834aef5c34..fa3719425216 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clonehero";
-  version = "1.1.0.6161";
+  version = "1.1.0.6169";
 
   src = fetchurl {
     url = "https://github.com/clonehero-game/releases/releases/download/v${finalAttrs.version}-final/Linux.x86_64-Standalone.tar";
-    hash = "sha256-hz/gdbaDA4UV5GzkPq8h5qIYIjc6VgkYtDM1dBYvbGg=";
+    hash = "sha256-+zzUdhoSEELREpBY1ZHrS2d9VJUhyukMfC9JwgpbXB8=";
   };
 
   __structuredAttrs = true;
