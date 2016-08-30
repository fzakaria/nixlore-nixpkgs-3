From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] php55: 5.5.36 -> 5.5.37 (security)
Date: Tue, 30 Aug 2016 03:03:00 +0000
Message-ID: <18105.patch.3d4d093b6ec5@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/3d4d093b6ec5c045f78cd4664acfc50b8054ab16
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://secure.php.net/ChangeLog-5.php#5.5.37.

(cherry picked from commit d6680b73c3e58604b6594c127542904ea5845ee4)
---
 pkgs/development/interpreters/php/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index bd2f2ac4a896..5d459bf6e1f2 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -289,7 +289,7 @@ let
 in {
 
   php55 = generic {
-    version = "5.5.36";
+    version = "5.5.37";
     sha256 = "1fvipg3p8m61kym2ir589vi1l6zm0r95rd97z5s6sq6ylgxfv114";
   };
 
