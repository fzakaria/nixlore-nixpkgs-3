From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] ngadmin: fix version date
Date: Thu, 21 May 2026 14:27:52 +0000
Message-ID: <522675.patch.233f0321f83e@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/233f0321f83ef931325a32f0b9eb40ae1e7fbda5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Alkorin/ngadmin/commit/5bf8650ce6d465b8cb1e570548819f0cefe9a87d was made at 2016-10-05
---
 pkgs/by-name/ng/ngadmin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngadmin/package.nix b/pkgs/by-name/ng/ngadmin/package.nix
index 1bb3de22ef0a..38980b49706c 100644
--- a/pkgs/by-name/ng/ngadmin/package.nix
+++ b/pkgs/by-name/ng/ngadmin/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "ngadmin";
-  version = "unstable-2020-10-05";
+  version = "unstable-2016-10-05";
 
   src = fetchFromGitHub {
     owner = "Alkorin";
