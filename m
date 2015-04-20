From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update 5.1.x.nix
Date: Mon, 20 Apr 2015 13:18:19 +0000
Message-ID: <7481.patch.249838633fa2@nixpkgs.nixlore.dev>
In-Reply-To: <7481@nixpkgs.nixlore.dev>
References: <7481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7481/commits/249838633fa25fe0cf1188bb90d6d957d8ba6aae
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrong dependency name
---
 pkgs/servers/sql/mysql/5.1.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql/5.1.x.nix b/pkgs/servers/sql/mysql/5.1.x.nix
index 8125032d73ee..38eb1a9bedd9 100644
--- a/pkgs/servers/sql/mysql/5.1.x.nix
+++ b/pkgs/servers/sql/mysql/5.1.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ps, ncurses, zlib, perl, openssl, net-tools }:
+{ stdenv, fetchurl, ps, ncurses, zlib, perl, openssl, nettools }:
 
 # Note: zlib is not required; MySQL can use an internal zlib.
 
