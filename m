From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pcloud: add nadir-ishiguro to maintainers
Date: Mon, 21 Dec 2026 12:30:46 +0000
Message-ID: <605496.patch.305c1ef217a2@nixpkgs.nixlore.dev>
In-Reply-To: <605496@nixpkgs.nixlore.dev>
References: <605496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605496/commits/305c1ef217a27ab37f009924624693d52bdf7ba2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bce4bcc43b3a87c2f1edc7d7241ae15f1814ad33)
---
 pkgs/by-name/pc/pcloud/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 1f1eebf3ed3f..e957f7e8bc0b 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -132,7 +132,10 @@ stdenv.mkDerivation {
     downloadPage = "https://www.pcloud.com/release-notes/linux.html";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ patryk27 ];
+    maintainers = with lib.maintainers; [
+      patryk27
+      nadir-ishiguro
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "pcloud";
   };
