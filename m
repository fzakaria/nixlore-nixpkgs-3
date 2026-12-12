From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pcloud: add nadir-ishiguro to maintainers
Date: Sat, 12 Dec 2026 14:26:21 +0000
Message-ID: <601373.patch.bce4bcc43b3a@nixpkgs.nixlore.dev>
In-Reply-To: <601373@nixpkgs.nixlore.dev>
References: <601373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601373/commits/bce4bcc43b3a87c2f1edc7d7241ae15f1814ad33
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212142621.teqkqxP-njBZiWvG_GdycAsOOs2DTXZHD-Fjm6mnuTo@z>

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
