From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/deskew/default.nix
Date: Sun, 25 Nov 2018 04:25:58 +0000
Message-ID: <51011.patch.e883866fbd2c@nixpkgs.nixlore.dev>
In-Reply-To: <51011@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011/commits/e883866fbd2ca4a150ca332e46690d602b7a70c8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: ryantm <ryan@ryantm.com>
---
 pkgs/applications/graphics/deskew/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/deskew/default.nix b/pkgs/applications/graphics/deskew/default.nix
index 7c0892127afe..71e2d82ea7ca 100644
--- a/pkgs/applications/graphics/deskew/default.nix
+++ b/pkgs/applications/graphics/deskew/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "A command line tool for deskewing scanned text documents.";
+    description = "A command line tool for deskewing scanned text documents";
     homepage = https://bitbucket.org/galfar/app-deskew/overview;
     license = licenses.mit;
     maintainers = with maintainers; [ryantm];
