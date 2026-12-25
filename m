From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smlnj: add poz to maintainers
Date: Fri, 25 Dec 2026 23:05:03 +0000
Message-ID: <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
In-Reply-To: <607433@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433/commits/34bd758e55ecb8fc0c775ac01fb74cb1e5b43f53
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlnj/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
index 3c30f026500e..2aa2a4051fdd 100644
--- a/pkgs/by-name/sm/smlnj/package.nix
+++ b/pkgs/by-name/sm/smlnj/package.nix
@@ -112,7 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
       fromSource
       binaryNativeCode
     ];
-    maintainers = [ lib.maintainers.skyesoss ];
+    maintainers = with lib.maintainers; [
+      skyesoss
+      poz
+    ];
     mainProgram = "sml";
     platforms = [
       "x86_64-linux"
