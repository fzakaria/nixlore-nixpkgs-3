From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hasklig: add pradyuman as maintainer
Date: Sun, 20 Dec 2026 11:57:38 +0000
Message-ID: <605044.patch.d5617e0d9708@nixpkgs.nixlore.dev>
In-Reply-To: <605044@nixpkgs.nixlore.dev>
References: <605044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605044/commits/d5617e0d970890f802808caa872c7dd52dae7f0a
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hasklig/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hasklig/package.nix b/pkgs/by-name/ha/hasklig/package.nix
index b820c20f4d01..1f10c9f03b91 100644
--- a/pkgs/by-name/ha/hasklig/package.nix
+++ b/pkgs/by-name/ha/hasklig/package.nix
@@ -27,6 +27,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Font with ligatures for Haskell code based off Source Code Pro";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ davidrusu ];
+    maintainers = with lib.maintainers; [
+      davidrusu
+      pradyuman
+    ];
   };
 })
