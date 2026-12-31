From: "Ricardo Steijn" <ricardo.steijn97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] labwc: add ricarch97 as maintainer
Date: Thu, 31 Dec 2026 01:49:09 +0000
Message-ID: <609677.patch.60467ee5b4e8@nixpkgs.nixlore.dev>
In-Reply-To: <609677@nixpkgs.nixlore.dev>
References: <609677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609677/commits/60467ee5b4e85673051e81c9b336248264fc1b95
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
index 7e1a05ee7620..0642634b609b 100644
--- a/pkgs/by-name/la/labwc/package.nix
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/labwc/labwc/blob/master/NEWS.md";
     license = lib.licenses.gpl2Plus;
     mainProgram = "labwc";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ricarch97 ];
     inherit (wayland.meta) platforms;
   };
 })
