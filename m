From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] wowup-cf: add Plarpoon to maintainers
Date: Thu, 31 Dec 2026 19:51:59 +0000
Message-ID: <609932.patch.9376772a3d61@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/9376772a3d615390bb5807a117390c783f60c81d
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wowup-cf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index 542830d846fa..74c35de6b9b7 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -35,7 +35,10 @@ appimageTools.wrapType2 {
     downloadPage = "https://github.com/WowUp/WowUp.CF/releases";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ pbek ];
+    maintainers = with lib.maintainers; [
+      pbek
+      Plarpoon
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
