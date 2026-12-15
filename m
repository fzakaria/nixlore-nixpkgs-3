From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] atlauncher: add iedame to maintainers
Date: Tue, 15 Dec 2026 15:37:29 +0000
Message-ID: <602818.patch.c26edeb6f684@nixpkgs.nixlore.dev>
In-Reply-To: <602818@nixpkgs.nixlore.dev>
References: <602818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602818/commits/c26edeb6f6841e191620d11879d473386bfe7c91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 85af12b22c934061017656dd14b1702163e8b17d)
---
 pkgs/by-name/at/atlauncher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 10622189beff..fae4f984ea73 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -128,7 +128,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://atlauncher.com";
     license = lib.licenses.gpl3;
     mainProgram = "atlauncher";
-    maintainers = with lib.maintainers; [ getpsyched ];
+    maintainers = with lib.maintainers; [
+      getpsyched
+      iedame
+    ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
