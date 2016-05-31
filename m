From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] postgresql93: 9.3.11 -> 9.3.12
Date: Tue, 31 May 2016 13:51:56 +0000
Message-ID: <15863.patch.f62bd73225b6@nixpkgs.nixlore.dev>
In-Reply-To: <15863@nixpkgs.nixlore.dev>
References: <15863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15863/commits/f62bd73225b6d6d36d5f061b131f6f3133b955f7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 3c401d17347d..3871ca497432 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -86,9 +86,9 @@ in {
   };
 
   postgresql93 = common {
-    version = "9.3.11";
+    version = "9.3.12";
     psqlSchema = "9.3";
-    sha256 = "08ba951nfiy516flaw352shj1zslxg4ryx3w5k0adls1r682l8ix";
+    sha256 = "0rrf24mw68lwxjjnbbaayizhhcylwnr7ij5d60vpzl467yi9wczk";
   };
 
   postgresql94 = common {
