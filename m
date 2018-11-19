From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easysnap: init -> 2018-11-19
Date: Mon, 19 Nov 2018 20:54:44 +0000
Message-ID: <50785.patch.6b9c738170bb@nixpkgs.nixlore.dev>
In-Reply-To: <50785@nixpkgs.nixlore.dev>
References: <50785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50785/commits/6b9c738170bb9e20a486b1cd77222bd2071a2160
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/easysnap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/easysnap/default.nix b/pkgs/tools/backup/easysnap/default.nix
index a8c726c9e161..7311f458876a 100644
--- a/pkgs/tools/backup/easysnap/default.nix
+++ b/pkgs/tools/backup/easysnap/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "sjau";
     repo = "easysnap";
-    rev = "aa2768762da7730aa3eb90fdc2190a8359976edc";
-    sha256 = "0csn7capsmlkin4cf1fgl766gvszvqfllqkiyz0g9bvbapxv7nba";
+    rev = "0d5726828646609fc90a8e2701f779ce5f1210df";
+    sha256 = "1xzqxz5111g5inx7qib7l99w9chllqfg6kkqyaxy95msza3xffb0";
   };
 
   installPhase = ''
