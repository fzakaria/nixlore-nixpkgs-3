From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium-hsts-preload-list: 161.0.8209.2 -> 162.0.8227.1
Date: Sun, 20 Dec 2026 00:10:35 +0000
Message-ID: <604859.patch.db9bb39ea807@nixpkgs.nixlore.dev>
In-Reply-To: <604859@nixpkgs.nixlore.dev>
References: <604859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604859/commits/db9bb39ea8078cb3fece36364761c9180c523c60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
index 17ee4b85f62c..743af5623279 100644
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-hsts-preload-list";
-  version = "161.0.8209.2";
+  version = "162.0.8227.1";
 
   src = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
-    hash = "sha256-+v7QxsV4zVFXWpgIE32xJotExVsxtB3Vof8dW45HUBg=";
+    hash = "sha256-xCU7kuhe9XedCKHMdvJl7+tmBg4f4cztaQ3hOhOaEts=";
   };
 
   dontUnpack = true;
