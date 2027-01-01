From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 1.0.2 -> 1.0.3
Date: Fri, 01 Jan 2027 09:40:11 +0000
Message-ID: <610092.patch.0fd482fb8726@nixpkgs.nixlore.dev>
In-Reply-To: <610092@nixpkgs.nixlore.dev>
References: <610092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610092/commits/0fd482fb8726eb90a1ef63f8a85c6e350c81248f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c9253a9a2e84bcab1fa3b8cd4677dd42d22af51)
---
 pkgs/by-name/ad/adguardhome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 57cecb700159..accdad201c88 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -10,15 +10,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "1.0.2";
+  version = "1.0.3";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IM+deFWD0cVLJr8koiKY0lMaVLLaSRoahCLuwDiqJ+0=";
+    hash = "sha256-lc8TFmjhbYXBPQcs7COiAMyba82+SL/2leE5IsNqvQY=";
   };
 
-  vendorHash = "sha256-gGU1FQtC/nfOY49xvRKLw0pR/Wm4J5E4+syCjqITLgE=";
+  vendorHash = "sha256-l14AfN+K5NKRZvYMwA3RPTKfPZ09fS25rB+tJzgZG8o=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src version;
