From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-jsonapi: 1.18.0 -> 1.18.2
Date: Tue, 29 Dec 2026 19:30:31 +0000
Message-ID: <609076.patch.708765512b46@nixpkgs.nixlore.dev>
In-Reply-To: <609076@nixpkgs.nixlore.dev>
References: <609076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609076/commits/708765512b46e7f14dcf99ea42efaefb6ef53ccc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index 3b6400ac3f1b..d2cb066af953 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.18.0";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8Ey027s0Er8i4RkLR4Gs+XcxH+Inz/FBzQ2LENiUc9k=";
+    hash = "sha256-K76ekfoyovyn9iHm3cBqLH6hyqjpk3qFCI8Y3Y6tiFE=";
   };
 
-  vendorHash = "sha256-T4xewjq/3fpHPR4MTkeNgrzlHbk89TNnh4uYCLG1bH0=";
+  vendorHash = "sha256-+A6pKJJlwFw6kwXZxcxrRGnAtO3Q4XkPRgraNYdIqv8=";
 
   subPackages = [ "." ];
 
