From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] atlauncher: add iedame to maintainers
Date: Sun, 29 Nov 2026 22:47:10 +0000
Message-ID: <595266.patch.85af12b22c93@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266/commits/85af12b22c934061017656dd14b1702163e8b17d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
