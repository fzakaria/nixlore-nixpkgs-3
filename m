From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: add Plarpoon to maintainers
Date: Thu, 31 Dec 2026 15:38:48 +0000
Message-ID: <609870.patch.41d2c974b405@nixpkgs.nixlore.dev>
In-Reply-To: <609870@nixpkgs.nixlore.dev>
References: <609870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609870/commits/41d2c974b405c46688eba74aed213442d224e2b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9376772a3d615390bb5807a117390c783f60c81d)
---
 pkgs/by-name/wo/wowup-cf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index fa2829521bf1..01fcaa529940 100644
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
