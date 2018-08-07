From: "Drakonis" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix spacing
Date: Tue, 07 Aug 2018 05:23:02 +0000
Message-ID: <44589.patch.271bd02f1ad7@nixpkgs.nixlore.dev>
In-Reply-To: <44589@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589/commits/271bd02f1ad7e4adb9fb2b73263964895e181060
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 072e3dc5ea10..61e0d141232d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18129,6 +18129,7 @@ with pkgs;
   };
 
   rclone = callPackage ../applications/networking/sync/rclone { };
+
   rclone-browser = callPackage ../applications/networking/sync/rclone/browser.nix { };
   
   rcs = callPackage ../applications/version-management/rcs { };
