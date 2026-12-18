From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipv6calc: add kamadorueda to maintainers
Date: Fri, 18 Dec 2026 03:58:49 +0000
Message-ID: <604054.patch.fb69bba6a2b6@nixpkgs.nixlore.dev>
In-Reply-To: <604054@nixpkgs.nixlore.dev>
References: <604054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604054/commits/fb69bba6a2b6a342b04e7a98bcdaa42c17b08c33
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipv6calc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index 801d0d3aee76..ed34fe75844b 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://www.deepspace6.net/projects/ipv6calc.html";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.linux;
   };
 })
