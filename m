From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ani-cli: add yvnth as maintainer
Date: Fri, 18 Dec 2026 14:51:26 +0000
Message-ID: <604240.patch.e1bdde107102@nixpkgs.nixlore.dev>
In-Reply-To: <604240@nixpkgs.nixlore.dev>
References: <604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604240/commits/e1bdde1071024e15c802ef93ebfc7d148a7832a3
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index 9877d509c0a5..37ec9491bca7 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -67,7 +67,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/pystardust/ani-cli";
     description = "Cli tool to browse and play anime";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ skykanin ];
+    maintainers = with lib.maintainers; [
+      skykanin
+      yvnth
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "ani-cli";
     sourceProvenance = with lib.sourceTypes; [
