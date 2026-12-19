From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] friction-graphics: add iedame to maintainers
Date: Sat, 19 Dec 2026 20:56:49 +0000
Message-ID: <604795.patch.c00f8668403a@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795/commits/c00f8668403ae55710f6207238d53fb5fc13b897
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fr/friction-graphics/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
index 641ccf2e89f3..1ee7fa0fe9c5 100644
--- a/pkgs/by-name/fr/friction-graphics/package.nix
+++ b/pkgs/by-name/fr/friction-graphics/package.nix
@@ -104,7 +104,10 @@ clangStdenv.mkDerivation (finalAttrs: {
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
