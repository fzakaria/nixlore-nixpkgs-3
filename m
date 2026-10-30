From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteor: 3.5.2 -> 3.6.4
Date: Fri, 30 Oct 2026 08:02:36 +0000
Message-ID: <580822.patch.39f5daec39e9@nixpkgs.nixlore.dev>
In-Reply-To: <580822@nixpkgs.nixlore.dev>
References: <580822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580822/commits/39f5daec39e9983fca3876b1ec10447e5aef1dee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index 90e7b48aaa1c..6eadbe9a451f 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -11,18 +11,18 @@
 }:
 
 let
-  version = "3.5.2";
+  version = "3.6.4";
 
   inherit (stdenv.hostPlatform) system;
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.linux.x86_64.tar.gz";
-      hash = "sha256-4YwcHrFmD9BU2ebeSHHt+LDMXTW1DnFHs8j1SltInAg=";
+      hash = "sha256-913y3/FAvBHCKrkotZM9dJRNA2r6fXWiuPGdzkUq030=";
     };
     aarch64-darwin = fetchurl {
       url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.arm64.tar.gz";
-      hash = "sha256-5utHDLdIaNQlnWg/gH4IZc1kBctnsu8KJYkRa/9NTSM=";
+      hash = "sha256-4vqnWX1JlceVBbVv9x14l1W7idpxmwndqTTqp2MuVtU=";
     };
   };
 in
