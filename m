From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.173.2 -> 0.174.0
Date: Fri, 01 Jan 2027 09:42:26 +0000
Message-ID: <610093.patch.713f5b809b57@nixpkgs.nixlore.dev>
In-Reply-To: <610093@nixpkgs.nixlore.dev>
References: <610093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610093/commits/713f5b809b571fc9ca69ec23baf25d55cb072882
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gohugoio/hugo/compare/v0.173.2...v0.174.0

Changelog: https://github.com/gohugoio/hugo/releases/tag/v0.174.0
---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 845de85b8e82..c99b66add9dd 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.173.2";
+  version = "0.174.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vJnAOj73OFJL/vUpOqOedfzkykHgnwULy68CMDy+0HY=";
+    hash = "sha256-qre8gVRCxL5ndMedjFc7ehDm4iuMB0VXONCBhUaMwWg=";
   };
 
-  vendorHash = "sha256-ssPOGRrYxLgbc2aNfi89f+n3OaXAGszIUWNGbGnofzo=";
+  vendorHash = "sha256-0IMxEg5vwFYoiyCn2SS+wbLUSo4nGv+eHUQTa8Tpl5s=";
 
   checkFlags =
     let
