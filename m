From: "Daniel Ehlers" <danielehlers@mindeye.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud: 9.0.0 -> 9.0.2
Date: Tue, 17 May 2016 15:02:17 +0000
Message-ID: <15523.patch.52c5fabfbb55@nixpkgs.nixlore.dev>
In-Reply-To: <15523@nixpkgs.nixlore.dev>
References: <15523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15523/commits/52c5fabfbb55a1473f6573bade2b1ce0a613ae50
X-GitHub-Login: sargon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/owncloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/owncloud/default.nix b/pkgs/servers/owncloud/default.nix
index 4e4424c5b003..3b9b6dd859c1 100644
--- a/pkgs/servers/owncloud/default.nix
+++ b/pkgs/servers/owncloud/default.nix
@@ -57,8 +57,8 @@ in {
   };
 
   owncloud90 = common {
-    versiona = "9.0.0";
-    sha256 = "0z57lc6z1h7yn1sa26q8qnhjxyjn0ydy3mf4yy4i9a3p198kfryi";
+    versiona = "9.0.2";
+    sha256 = "845c43fe981fa0fd07fc3708f41f1ea15ecb11c2a15c65a4de191fc85b237c74";
   };
 
 }
