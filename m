From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/orca-ide: meta updates
Date: Sat, 21 Nov 2026 20:05:07 +0000
Message-ID: <591444.patch.980be693ee78@nixpkgs.nixlore.dev>
In-Reply-To: <591444@nixpkgs.nixlore.dev>
References: <591444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591444/commits/980be693ee784e2727bb847819972e716fc4cd28
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-ide/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
index 6b0f36287a5e..95eb86765fc5 100644
--- a/pkgs/by-name/or/orca-ide/package.nix
+++ b/pkgs/by-name/or/orca-ide/package.nix
@@ -37,8 +37,10 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    description = "Next-gen IDE for working with a fleet of parallel coding agents";
-    homepage = "https://github.com/stablyai/orca";
+    description = "Desktop IDE for running parallel AI coding agents across git worktrees";
+    homepage = "https://orca.dev";
+    downloadPage = "https://orca.dev/download";
+    changelog = "https://github.com/stablyai/orca/releases";
     license = lib.licenses.mit;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
@@ -50,4 +52,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = pname;
   };
-}
\ No newline at end of file
+}
