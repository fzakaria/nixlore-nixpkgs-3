From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsnes2: add iedame to maintainers
Date: Tue, 22 Dec 2026 14:37:14 +0000
Message-ID: <605995.patch.11dadb5df68d@nixpkgs.nixlore.dev>
In-Reply-To: <605995@nixpkgs.nixlore.dev>
References: <605995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605995/commits/11dadb5df68d715cc8f3775f1ef63ed9893d0a58
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/zs/zsnes2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index 4eebcf4a969e..98d99766a910 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/xyproto/zsnes";
     changelog = "https://github.com/xyproto/zsnes/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "zsnes";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
