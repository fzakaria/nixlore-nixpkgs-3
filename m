From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] qmarkdowntextedit: fix version date
Date: Thu, 21 May 2026 14:29:00 +0000
Message-ID: <522675.patch.cf7ecfa0bedc@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/cf7ecfa0bedcd6864ba8b195f2c82794031bba9c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pbek/qmarkdowntextedit/commit/a23cc53e7e40e9dcfd0f815b2b3b6a5dc7304405 was made at 2023-05-02
---
 pkgs/by-name/qm/qmarkdowntextedit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmarkdowntextedit/package.nix b/pkgs/by-name/qm/qmarkdowntextedit/package.nix
index 56df28267e51..42dffdc79239 100644
--- a/pkgs/by-name/qm/qmarkdowntextedit/package.nix
+++ b/pkgs/by-name/qm/qmarkdowntextedit/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "qmarkdowntextedit";
-  version = "unstable-2023-04-02";
+  version = "unstable-2023-05-02";
 
   src = fetchFromGitHub {
     owner = "pbek";
