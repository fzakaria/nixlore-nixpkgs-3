From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql-5.1.x: add net-tools dependency
Date: Mon, 20 Apr 2015 13:18:18 +0000
Message-ID: <7481.patch.37499dcaaf3a@nixpkgs.nixlore.dev>
In-Reply-To: <7481@nixpkgs.nixlore.dev>
References: <7481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7481/commits/37499dcaaf3af10e7d351138a2ecb76e5fbcbdbe
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/5.1.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql/5.1.x.nix b/pkgs/servers/sql/mysql/5.1.x.nix
index caf6149e62c0..8125032d73ee 100644
--- a/pkgs/servers/sql/mysql/5.1.x.nix
+++ b/pkgs/servers/sql/mysql/5.1.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ps, ncurses, zlib, perl, openssl }:
+{ stdenv, fetchurl, ps, ncurses, zlib, perl, openssl, net-tools }:
 
 # Note: zlib is not required; MySQL can use an internal zlib.
 
