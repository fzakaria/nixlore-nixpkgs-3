From: "ibor" <git@ibormuth.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.csv: Fix source URL (upstream migrated to GitHub)
Date: Thu, 19 Oct 2017 07:27:01 +0000
Message-ID: <30570.patch.fa9b3f245a1d@nixpkgs.nixlore.dev>
In-Reply-To: <30570@nixpkgs.nixlore.dev>
References: <30570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30570/commits/fa9b3f245a1d9756d9783b41975f737df04e03cb
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csv/default.nix b/pkgs/development/ocaml-modules/csv/default.nix
index 751d40ff706d..b8730c6ee7d7 100644
--- a/pkgs/development/ocaml-modules/csv/default.nix
+++ b/pkgs/development/ocaml-modules/csv/default.nix
@@ -4,8 +4,8 @@ let param =
   if stdenv.lib.versionAtLeast ocaml.version "4.2"
   then {
     version = "1.7";
-    url = https://math.umons.ac.be/anum/software/csv/csv-1.7.tar.gz;
-    sha256 = "1mmcjiiz0jppgipavpph5kn04xcpalw4scbjrw2z3drghvr3qqwf";
+    url = https://github.com/Chris00/ocaml-csv/releases/download/1.7/csv-1.7.tar.gz;
+    sha256 = "0696jg3404kq1x97lxvy6r82ldsryycd7lbckp9vyq4myn736zhh";
     lwtSupport = true;
   } else {
     version = "1.5";
