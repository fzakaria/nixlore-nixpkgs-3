From: "David Isaksson" <davidisaksson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegis-rs: 0.5.1 -> 0.6.0
Date: Fri, 25 Dec 2026 10:12:38 +0000
Message-ID: <607170.patch.fad990270390@nixpkgs.nixlore.dev>
In-Reply-To: <607170@nixpkgs.nixlore.dev>
References: <607170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607170/commits/fad990270390d7c17a6a42dda3b16d0708d25dee
X-GitHub-Login: Granddave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegis-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
index 4d5c02db0043..64e6bc6cf863 100644
--- a/pkgs/by-name/ae/aegis-rs/package.nix
+++ b/pkgs/by-name/ae/aegis-rs/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aegis-rs";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "Granddave";
     repo = "aegis-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XJmStg3SoT+vYVz7twCPjVLr0ayvF08h4WJfwY1qsYk=";
+    hash = "sha256-b7+srs/yhrVKapN9dyXEd0DmhLkvEFTIS/1HeA+C/K8=";
   };
-  cargoHash = "sha256-4Uzar6NHC4RwnHvn9c/u+uU45EzXFvMBwjP60JOwcog=";
+  cargoHash = "sha256-2b0MxY15oAaG+7rcxhYD3RpGsDBqMqmpMqRCFyRyONc=";
 
   passthru.updateScript = nix-update-script { };
 
