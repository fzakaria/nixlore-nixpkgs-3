From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] pantheon.elementary-greeter: fix version date
Date: Thu, 21 May 2026 14:28:09 +0000
Message-ID: <522675.patch.0fa43a20b254@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/0fa43a20b254a8705d05320b8c6df3c268e54c7e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/greeter/commit/5510466126f7aa3412a21c055d59f8eb5fcc8d29 was made at 2026-01-12
---
 pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index 003d7b79e9fa..f7e9c2a2bef8 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation {
   pname = "elementary-greeter";
-  version = "8.1.2-unstable-2025-01-12";
+  version = "8.1.2-unstable-2026-01-12";
 
   src = fetchFromGitHub {
     owner = "elementary";
