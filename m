From: "Drakonis" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update browser.nix
Date: Tue, 07 Aug 2018 05:23:03 +0000
Message-ID: <44589.patch.9d43324021a1@nixpkgs.nixlore.dev>
In-Reply-To: <44589@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589/commits/9d43324021a1bed3d36dabaddf554ddebdd76e4e
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rclone/browser.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
index 8c93c1f6e93b..0ab6145749e6 100644
--- a/pkgs/applications/networking/sync/rclone/browser.nix
+++ b/pkgs/applications/networking/sync/rclone/browser.nix
@@ -17,5 +17,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/mmozeiko/RcloneBrowser;
     license = licenses.unlicense;
     platforms = platforms.linux;
+    maintainers = [];
   };
 }
