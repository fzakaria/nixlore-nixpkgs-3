From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgbadger: 13.2 -> 13.4
Date: Wed, 30 Dec 2026 06:41:13 +0000
Message-ID: <609312.patch.53c53a939b5e@nixpkgs.nixlore.dev>
In-Reply-To: <609312@nixpkgs.nixlore.dev>
References: <609312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609312/commits/53c53a939b5e00120a50386f87d9c67b1271bd6d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/pg/pgbadger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgbadger/package.nix b/pkgs/by-name/pg/pgbadger/package.nix
index 256c7ba281ca..4a44e447824f 100644
--- a/pkgs/by-name/pg/pgbadger/package.nix
+++ b/pkgs/by-name/pg/pgbadger/package.nix
@@ -11,13 +11,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "pgbadger";
-  version = "13.2";
+  version = "13.4";
 
   src = fetchFromGitHub {
     owner = "darold";
     repo = "pgbadger";
     tag = "v${version}";
-    hash = "sha256-i2EamGk+urwTQNaiphJw0QIjLq/OpRdQzsR6ytaZc7k=";
+    hash = "sha256-QYAGP/lUXtHGCirIJHUyrRP1ZADL52rfM4QYZvG5EH8=";
   };
 
   postPatch = ''
