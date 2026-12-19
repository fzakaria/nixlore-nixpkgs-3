From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] friction-graphics: add iedame to maintainers
Date: Sat, 19 Dec 2026 20:56:49 +0000
Message-ID: <604795.patch.a9cb6925382d@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795/commits/a9cb6925382daaa70948447dc68ac839f70036d5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fr/friction-graphics/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
index 92b4f85f0e08..f0cc3cbb25ab 100644
--- a/pkgs/by-name/fr/friction-graphics/package.nix
+++ b/pkgs/by-name/fr/friction-graphics/package.nix
@@ -99,7 +99,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://friction.graphics/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ socksy ];
+    maintainers = with lib.maintainers; [
+      iedame
+      socksy
+    ];
     mainProgram = "friction";
   };
 })
