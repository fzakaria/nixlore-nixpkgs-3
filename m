From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] php70: 7.0.10 -> 7.0.11 (security)
Date: Wed, 23 Nov 2016 17:17:07 +0000
Message-ID: <20659.patch.a831aa5c2ea0@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/a831aa5c2ea08e59db7ab3055ebb610c2b635046
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://secure.php.net/ChangeLog-7.php#7.0.11.
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 9ae5865b0d7f..811b1a3817c3 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -305,7 +305,7 @@ in {
   };
 
   php70 = generic {
-    version = "7.0.10";
-    sha256 = "1ppn17n5klhs1b2mcbbxxiqq4xvdbmv8p866q0qnk61nlzjvnmc0";
+    version = "7.0.11";
+    sha256 = "1wgpkfzpiap29nxjzqjjvpgirpg61n61xbqq9f25i60lq6fp56zr";
   };
 }
