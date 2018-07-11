From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mic.liamg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed license
Date: Wed, 11 Jul 2018 18:13:39 +0000
Message-ID: <43376.patch.69917c6c997f@nixpkgs.nixlore.dev>
In-Reply-To: <43376@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376/commits/69917c6c997fc11711a83db4e339deac2cc5045a
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Michal Minář <mic.liamg@gmail.com>
---
 pkgs/development/misc/google-clasp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/google-clasp/default.nix b/pkgs/development/misc/google-clasp/default.nix
index 71f8f2f52dee..105104ebd721 100644
--- a/pkgs/development/misc/google-clasp/default.nix
+++ b/pkgs/development/misc/google-clasp/default.nix
@@ -12,7 +12,7 @@ in
   meta = {
     description = "Command Line tool for Google Apps Script Projects";
     homepage = https://developers.google.com/apps-script/guides/clasp;
-    license = stdenv.lib.licenses.apache2;
+    license = stdenv.lib.licenses.asl20;
     maintainers = [ stdenv.lib.maintainers.michojel ];
     priority = 100;
   };
