From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-swagger: 0.36.6 -> 0.38.0
Date: Sat, 31 Oct 2026 22:07:31 +0000
Message-ID: <581555.patch.e023e5bba415@nixpkgs.nixlore.dev>
In-Reply-To: <581555@nixpkgs.nixlore.dev>
References: <581555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581555/commits/e023e5bba415f04a50fbf1c5c1632db36cc3a523
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-swagger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-swagger/package.nix b/pkgs/by-name/go/go-swagger/package.nix
index e3d073b0da50..e7bf710709f2 100644
--- a/pkgs/by-name/go/go-swagger/package.nix
+++ b/pkgs/by-name/go/go-swagger/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-swagger";
-  version = "0.36.6";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "go-swagger";
     repo = "go-swagger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-toW7tpYYioEOTUDH8xVbpNSco303NUO7CpU/GGJKYtI=";
+    hash = "sha256-wSl/swh8xg/Fu0tLIpEjeY97TC4ZLOV0YaeY5TfnJmk=";
   };
 
-  vendorHash = "sha256-bOtZLwX+m+JukowqWeqayaq+L0TP5PTMyox0AWWysmk=";
+  vendorHash = "sha256-5sjK1Q39vl5lJtKzr00vl5hLoxSSTHr7gujoi/zQcnc=";
 
   doCheck = false;
 
