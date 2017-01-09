From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundler: 1.13.6 -> 1.13.7
Date: Mon, 09 Jan 2017 18:17:09 +0000
Message-ID: <21767.patch.605ec663428f@nixpkgs.nixlore.dev>
In-Reply-To: <21767@nixpkgs.nixlore.dev>
References: <21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21767/commits/605ec663428f351c04995e54b19026e556d9f6ea
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler/default.nix b/pkgs/development/ruby-modules/bundler/default.nix
index 8f1280012357..1b4fa2851422 100644
--- a/pkgs/development/ruby-modules/bundler/default.nix
+++ b/pkgs/development/ruby-modules/bundler/default.nix
@@ -4,8 +4,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "1.13.6";
-  sha256 = "1xyhy9cn8w9passp64p6hb3df2fpiqbds6rj7xha1335xpgj5zgs";
+  version = "1.13.7";
+  sha256 = "1avvvdzw0k5k2m5n79b96nkmdfd0sjamc676fz7asz4prz2wiw59";
   dontPatchShebangs = true;
 
   postFixup = ''
