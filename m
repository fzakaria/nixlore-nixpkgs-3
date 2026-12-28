From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.172.3 -> 0.173.2
Date: Mon, 28 Dec 2026 02:44:55 +0000
Message-ID: <608309.patch.3b4cdd7a8d3c@nixpkgs.nixlore.dev>
In-Reply-To: <608309@nixpkgs.nixlore.dev>
References: <608309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608309/commits/3b4cdd7a8d3cfe9e2a4476848aaabb3cb5b602db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index c6379cec7a70..845de85b8e82 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.172.3";
+  version = "0.173.2";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tKyqXPCzEjArbp1Lofyjt3plxhCVDvsqRcli4Sy+Dqk=";
+    hash = "sha256-vJnAOj73OFJL/vUpOqOedfzkykHgnwULy68CMDy+0HY=";
   };
 
-  vendorHash = "sha256-n7IQLHus14p6QHAnJ06wFYvDvw+Ktd7CJB4/lyrdOvk=";
+  vendorHash = "sha256-ssPOGRrYxLgbc2aNfi89f+n3OaXAGszIUWNGbGnofzo=";
 
   checkFlags =
     let
