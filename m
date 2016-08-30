From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] firefox-esr: 45.1.1 -> 45.2.0
Date: Tue, 30 Aug 2016 03:02:51 +0000
Message-ID: <18105.patch.b0e30ba444c7@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/b0e30ba444c7bd1421e90c282304813b8c996629
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c832dceb2b9b5e582c4abe801c0a648bc0c174f)
---
 pkgs/applications/networking/browsers/firefox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index d6dc5d57c0d2..d914db0a548b 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -139,8 +139,8 @@ in {
 
   firefox-esr-unwrapped = common {
     pname = "firefox-esr";
-    version = "45.1.1esr";
-    sha256 = "0qj5s006m68d1fq2k0759dj3a7m615dz3xqkl7jxzgff3jm3czm2";
+    version = "45.2.0esr";
+    sha256 = "0jw0firs0rsg1a6msxbw6kar49rlscbnwmasvhcwjca20ds9fwhs";
   };
 
 }
