From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.20.5 -> 4.21.1
Date: Fri, 25 Dec 2026 04:53:04 +0000
Message-ID: <607125.patch.5662ee2ee711@nixpkgs.nixlore.dev>
In-Reply-To: <607125@nixpkgs.nixlore.dev>
References: <607125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607125/commits/5662ee2ee7111395d63b5ee6ce98e20407a4e206
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadow-maint/shadow/compare/4.20.5...4.21.1

Changelog: https://github.com/shadow-maint/shadow/releases/tag/4.21.1
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 630c357aaf97..00fe88fe09ec 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -34,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.20.5";
+  version = "4.21.1";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-MzIxRtb3RnTCq81e3gmAjGirTrTQE+kOEDKNv3O5bik=";
+    hash = "sha256-osgwMbDQUxP4UV0SH6nPcOWTujFKgFMkhPtZrwt01Wo=";
   };
 
   outputs = [
