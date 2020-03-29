From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] leo-editor: fix makeDesktopItem categories
Date: Sun, 29 Mar 2020 04:23:59 +0000
Message-ID: <83644.patch.2065d63e6075@nixpkgs.nixlore.dev>
In-Reply-To: <83644@nixpkgs.nixlore.dev>
References: <83644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83644/commits/2065d63e6075b798ce5d441bba26bc7f140d4b93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/leo-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
index 971829ab31da..f7c6d80dbf1a 100644
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ b/pkgs/applications/editors/leo-editor/default.nix
@@ -25,7 +25,7 @@ mkDerivation rec {
     desktopName = "Leo";
     genericName = "Text Editor";
     categories = lib.concatStringsSep ";" [
-      "Application" "Development" "IDE" "QT"
+      "Application" "Development" "IDE"
     ];
     startupNotify = "false";
     mimeType = lib.concatStringsSep ";" [
