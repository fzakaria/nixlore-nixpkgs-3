From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] rfdump: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:38 +0000
Message-ID: <606072.patch.e669d1078285@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/e669d1078285de7d2572eb623ed4219a6f7fd238
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rfdump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rf/rfdump/package.nix b/pkgs/by-name/rf/rfdump/package.nix
index 5c9c40746e70..6d64f6c413c9 100644
--- a/pkgs/by-name/rf/rfdump/package.nix
+++ b/pkgs/by-name/rf/rfdump/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.rfdump.org/";
     changelog = "https://salsa.debian.org/pkg-security-team/rfdump/-/blob/debian/master/ChangeLog";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "rfdump";
     platforms = lib.platforms.all;
   };
