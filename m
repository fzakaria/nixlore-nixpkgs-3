From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valentina: 0.6.0.0a -> 0.6.1
Date: Thu, 15 Nov 2018 17:18:21 +0000
Message-ID: <50413.patch.30f3d474d19a@nixpkgs.nixlore.dev>
In-Reply-To: <50413@nixpkgs.nixlore.dev>
References: <50413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50413/commits/30f3d474d19a4e40a73e4d01e48ba4c46deeb37a
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/valentina/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/valentina/default.nix b/pkgs/applications/misc/valentina/default.nix
index f5c0e1fe1a3c..44c1bcd81089 100644
--- a/pkgs/applications/misc/valentina/default.nix
+++ b/pkgs/applications/misc/valentina/default.nix
@@ -8,12 +8,12 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "valentina-${version}";
-  version = "0.6.0.0a";
+  version = "0.6.1";
 
   src = fetchhg {
     url = "https://bitbucket.org/dismine/valentina";
-    rev = "ccd68eba533a82aeb2dd3702124899a37c23ded5";
-    sha256 = "1qmxm6pwwass2kpyg41nhkmyq0g74pyk517sq68dcgs6340ii7fs";
+    rev = "v${version}";
+    sha256 = "0dxk2av7xbsd233sr9wa1hamzb7pp8yx6p5b43rsnvnzchkqf423";
   };
 
   postPatch = ''
