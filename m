From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-swagger: 0.36.6 -> 0.37.0
Date: Sat, 31 Oct 2026 22:07:31 +0000
Message-ID: <581555.patch.e72bfa1528a5@nixpkgs.nixlore.dev>
In-Reply-To: <581555@nixpkgs.nixlore.dev>
References: <581555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581555/commits/e72bfa1528a55d47c233ad5ce6da36de55ef01cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-swagger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-swagger/package.nix b/pkgs/by-name/go/go-swagger/package.nix
index e3d073b0da50..dd49f732ca93 100644
--- a/pkgs/by-name/go/go-swagger/package.nix
+++ b/pkgs/by-name/go/go-swagger/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-swagger";
-  version = "0.36.6";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "go-swagger";
     repo = "go-swagger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-toW7tpYYioEOTUDH8xVbpNSco303NUO7CpU/GGJKYtI=";
+    hash = "sha256-2f4QFMBNm89vTaCS3PdupO7ObJN1PRUEXvR2m9w71Hw=";
   };
 
-  vendorHash = "sha256-bOtZLwX+m+JukowqWeqayaq+L0TP5PTMyox0AWWysmk=";
+  vendorHash = "sha256-QY6VV6Yf0RnigTmpdBbXwRCzsdarMwS3493RMfVltjk=";
 
   doCheck = false;
 
