From: "Wyatt Brubaker" <Wyattabrubaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aranym: add monkefacemode as maintainer
Date: Fri, 18 Dec 2026 23:57:20 +0000
Message-ID: <604454.patch.37fecbe6e175@nixpkgs.nixlore.dev>
In-Reply-To: <604454@nixpkgs.nixlore.dev>
References: <604454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604454/commits/37fecbe6e17540e4040cbd3eb3648530d60b68cb
X-GitHub-Login: MonkeFaceMode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aranym/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index 1a62a215d650..7faaef6a7f6c 100644
--- a/pkgs/by-name/ar/aranym/package.nix
+++ b/pkgs/by-name/ar/aranym/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "aranym";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.monkefacemode ];
     platforms = lib.platforms.unix;
     # never successfully built on Hydra for darwin or aarch64 linux
     broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
