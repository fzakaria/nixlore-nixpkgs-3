From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Switch to plaintext changelog link
Date: Sun, 28 Apr 2019 12:53:23 +0000
Message-ID: <60371.patch.4f72cbe2da71@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371/commits/4f72cbe2da7194541510d0c3fe9175b1bb4c4fc2
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: 7c6f434c <7c6f434c@mail.ru>
---
 pkgs/applications/misc/hello/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index b48e47eaae6b..63a8af99f7cf 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
       It is fully customizable.
     '';
     homepage = https://www.gnu.org/software/hello/manual/;
-    changelog = "http://git.savannah.gnu.org/cgit/hello.git/tree/NEWS?h=v${version}";
+    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.eelco ];
     platforms = platforms.all;
