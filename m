From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cro-mag-rally: fix license
Date: Sat, 02 Jan 2027 09:40:42 +0000
Message-ID: <610496.patch.86a1e3cf8ca0@nixpkgs.nixlore.dev>
In-Reply-To: <610496@nixpkgs.nixlore.dev>
References: <610496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610496/commits/86a1e3cf8ca016bed7475f859e222c962885187f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index 56ba7a79fbe3..13cc80a8ab77 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Port of Cro-Mag Rally, a 2000 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/CroMagRally";
     changelog = "https://github.com/jorio/CroMagRally/releases";
-    license = lib.licenses.cc-by-sa-40;
+    license = lib.licenses.cc-by-nc-sa-40;
     maintainers = with lib.maintainers; [ lux ];
     platforms = lib.platforms.linux;
     mainProgram = "CroMagRally";
