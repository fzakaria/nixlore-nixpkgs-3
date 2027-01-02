From: "LevXddd" <214400558+LevXddd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tio: add LevXddd as maintainer
Date: Sat, 02 Jan 2027 13:31:50 +0000
Message-ID: <610565.patch.9d82a8619d6e@nixpkgs.nixlore.dev>
In-Reply-To: <610565@nixpkgs.nixlore.dev>
References: <610565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610565/commits/9d82a8619d6e1586c00cc54049737fe0146cd212
X-GitHub-Login: LevXddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
index f29189450d9d..086d7ca62b80 100644
--- a/pkgs/by-name/ti/tio/package.nix
+++ b/pkgs/by-name/ti/tio/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Serial console TTY";
     homepage = "https://tio.github.io/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.LevXddd ];
     mainProgram = "tio";
     platforms = lib.platforms.unix;
   };
