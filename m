From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Shorten description
Date: Wed, 04 Oct 2017 07:40:45 +0000
Message-ID: <30074.patch.d7e454377fe8@nixpkgs.nixlore.dev>
In-Reply-To: <30074@nixpkgs.nixlore.dev>
References: <30074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30074/commits/d7e454377fe80cae1280eee1b1bee787ce99ea0d
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/fastlane/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/fastlane/default.nix b/pkgs/tools/admin/fastlane/default.nix
index c4810e3b51e7..b9008c919bf3 100644
--- a/pkgs/tools/admin/fastlane/default.nix
+++ b/pkgs/tools/admin/fastlane/default.nix
@@ -6,10 +6,11 @@ bundlerEnv rec {
   gemdir = ./.;
 
   meta = with lib; {
-    description = "fastlane is a tool for iOS and Android developers to automate tedious tasks like generating screenshots, dealing with provisioning profiles, and releasing your application.";
-    homepage    = https://github.com/fastlane/fastlane;
-    license     = licenses.mit;
-    maintainers = with maintainers; [
+    description     = "A tool to automate building and releasing iOS and Android apps";
+    longDescription = "fastlane is a tool for iOS and Android developers to automate tedious tasks like generating screenshots, dealing with provisioning profiles, and releasing your application.";
+    homepage        = https://github.com/fastlane/fastlane;
+    license         = licenses.mit;
+    maintainers     = with maintainers; [
       peterromfeldhk
     ];
   };
