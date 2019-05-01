From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Edited description
Date: Wed, 01 May 2019 09:17:35 +0000
Message-ID: <60610.patch.48f9eb3f7da4@nixpkgs.nixlore.dev>
In-Reply-To: <60610@nixpkgs.nixlore.dev>
References: <60610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60610/commits/48f9eb3f7da42f5a8defd0e60d006a7928a30a1f
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there is a scope for tags in meta.
---
 pkgs/data/fonts/hanazono/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/hanazono/default.nix b/pkgs/data/fonts/hanazono/default.nix
index 27459b2d1f3f..d63f2c413e8d 100644
--- a/pkgs/data/fonts/hanazono/default.nix
+++ b/pkgs/data/fonts/hanazono/default.nix
@@ -16,9 +16,10 @@ in fetchzip {
   sha256 = "0z0fgrjzp0hqqnhfisivciqpxd2br2w2q9mvxkglj44np2q889w2";
 
   meta = with stdenv.lib; {
-    description = "Free kanji font containing 96,327 characters";
+    description = "Free CJK font containing 100K CJK glyphs";
     homepage = http://fonts.jp/hanazono/;
-
+    longDescription = ''CJK font from a Japanese foundry,
+    contains CJK Ext-A through EXT-F implemented in full'';
     # Dual-licensed under OFL and the following:
     # This font is a free software.
     # Unlimited permission is granted to use, copy, and distribute it, with
