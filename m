From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] tiledb: 1.7.0 -> 1.7.1
Date: Mon, 06 Jan 2020 17:26:45 +0000
Message-ID: <77106.patch.1d8e9b1cf8a6@nixpkgs.nixlore.dev>
In-Reply-To: <77106@nixpkgs.nixlore.dev>
References: <77106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77106/commits/1d8e9b1cf8a6bd10af02daf4a9572d2f3bb734f4
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tiledb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
index 605307e080ef..0ea9143ea204 100644
--- a/pkgs/development/libraries/tiledb/default.nix
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tiledb";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "TileDB-Inc";
     repo = "TileDB";
     rev = version;
-    sha256 = "07wh9q72vsaf5j2m2c6cfmllwhr3m9f8xzg8h0i6mhd7d0wr4lna";
+    sha256 = "1zikn5cbanl9ndyjdbcn9amxsr76zy3b1zaiwcgdq1llx174i0rx";
   };
 
   nativeBuildInputs = [
