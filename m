From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fim: add Holiu618 to maintainer
Date: Sat, 02 Jan 2027 16:08:40 +0000
Message-ID: <610669.patch.8aa0a869d7ee@nixpkgs.nixlore.dev>
In-Reply-To: <610669@nixpkgs.nixlore.dev>
References: <610669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610669/commits/8aa0a869d7ee19743caad2ff384d09a52ad7ad60
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
index 858f1b9aee56..59938e1631f3 100644
--- a/pkgs/by-name/fi/fim/package.nix
+++ b/pkgs/by-name/fi/fim/package.nix
@@ -91,6 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.nongnu.org/fbi-improved/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Holiu618 ];
   };
 })
