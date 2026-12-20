From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xits-math: adopt by eclairevoyant
Date: Sun, 20 Dec 2026 19:23:04 +0000
Message-ID: <605175.patch.1bd86cee8613@nixpkgs.nixlore.dev>
In-Reply-To: <605175@nixpkgs.nixlore.dev>
References: <605175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605175/commits/1bd86cee8613442cd560b5be41183be9d228c9dc
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220192304.yev1Sj34tcZnMOYH8U67KkXnHFz4DgR_0AYUsPRt_Y0@z>

---
 pkgs/by-name/xi/xits-math/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xits-math/package.nix b/pkgs/by-name/xi/xits-math/package.nix
index dbebb6c8d43f..f5b02f9d7cc3 100644
--- a/pkgs/by-name/xi/xits-math/package.nix
+++ b/pkgs/by-name/xi/xits-math/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "OpenType implementation of STIX fonts with math support";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.eclairevoyant ];
   };
 })
