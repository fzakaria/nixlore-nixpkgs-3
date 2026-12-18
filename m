From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mos: adopt by eclairevoyant
Date: Fri, 18 Dec 2026 16:53:09 +0000
Message-ID: <604306.patch.3ac5c57d78ca@nixpkgs.nixlore.dev>
In-Reply-To: <604306@nixpkgs.nixlore.dev>
References: <604306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604306/commits/3ac5c57d78ca96dbda49642d49448e42f96dfef0
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mos/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mos/package.nix b/pkgs/by-name/mo/mos/package.nix
index 580b811e711a..f2d6bcb5356b 100644
--- a/pkgs/by-name/mo/mos/package.nix
+++ b/pkgs/by-name/mo/mos/package.nix
@@ -32,7 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://mos.caldis.me/";
     changelog = "https://github.com/Caldis/Mos/releases/tag/${finalAttrs.version}";
     license = lib.licenses.cc-by-nc-40;
-    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    maintainers = with lib.maintainers; [
+      eclairevoyant
+      xiaoxiangmoe
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.darwin;
   };
