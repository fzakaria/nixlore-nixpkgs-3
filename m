From: "Kaz Wesley" <keziahw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocaml-sqlite3 minimumOCamlVersion
Date: Wed, 08 Jan 2020 03:45:22 +0000
Message-ID: <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
In-Reply-To: <77295@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295/commits/a1ee5cf70898ce8542bbbf74a4ae80a16d142415
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/sqlite3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
index b197706f955c..f47d7d37631f 100644
--- a/pkgs/development/ocaml-modules/sqlite3/default.nix
+++ b/pkgs/development/ocaml-modules/sqlite3/default.nix
@@ -3,6 +3,7 @@
 buildDunePackage rec {
   pname = "sqlite3";
   version = "5.0.1";
+  minimumOCamlVersion = "4.05";
 
   src = fetchurl {
     url = "https://github.com/mmottl/sqlite3-ocaml/releases/download/${version}/sqlite3-${version}.tbz";
