From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monetdb: Add meta.platforms
Date: Sat, 21 Apr 2018 15:03:21 +0000
Message-ID: <39306.patch.1c67d991c02b@nixpkgs.nixlore.dev>
In-Reply-To: <39306@nixpkgs.nixlore.dev>
References: <39306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39306/commits/1c67d991c02bf7eea89261e5eddddb886ace9d1f
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/monetdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
index 09b5b25847f5..5f7e879819e9 100644
--- a/pkgs/servers/sql/monetdb/default.nix
+++ b/pkgs/servers/sql/monetdb/default.nix
@@ -18,6 +18,7 @@ in stdenv.mkDerivation rec {
     description = "An open source database system";
     homepage = https://www.monetdb.org/;
     license = licenses.mpl20;
+    platforms = platforms.unix;
     maintainers = [ maintainers.StillerHarpo ];
   };
 }
