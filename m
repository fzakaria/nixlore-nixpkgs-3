From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix description
Date: Sun, 02 Dec 2018 06:41:11 +0000
Message-ID: <51373.patch.ddee75849b81@nixpkgs.nixlore.dev>
In-Reply-To: <51373@nixpkgs.nixlore.dev>
References: <51373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51373/commits/ddee75849b81fa06345720084a039e87673dc0ae
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: mt-caret <mtakeda.enigsol@gmail.com>
---
 pkgs/tools/compression/dejsonlz4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
index 07698bc3ae74..3f475913a0fa 100644
--- a/pkgs/tools/compression/dejsonlz4/default.nix
+++ b/pkgs/tools/compression/dejsonlz4/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     '';
 
     meta = with stdenv.lib; {
-      description = " Decompress Mozilla Firefox bookmarks backup files";
+      description = "Decompress Mozilla Firefox bookmarks backup files";
       homepage = https://github.com/avih/dejsonlz4;
       license = licenses.bsd2;
       maintainers = with maintainers; [ mt-caret ];
