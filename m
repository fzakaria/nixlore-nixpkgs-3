From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jawiki-all-titles-in-ns0: 0-unstable-2026-11-01 -> 0-unstable-2026-12-01
Date: Mon, 21 Dec 2026 12:32:24 +0000
Message-ID: <605497.patch.552463cfba5d@nixpkgs.nixlore.dev>
In-Reply-To: <605497@nixpkgs.nixlore.dev>
References: <605497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605497/commits/552463cfba5deaca2bf72ceb30a83eb7756fcd5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
index cd31570f5d99..b246c47a792f 100644
--- a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
+++ b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "jawiki-all-titles-in-ns0";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "musjj";
     repo = "jawiki-archive";
-    rev = "46b954655c368f48435a6bf7ae290d5b0d877c4a";
-    hash = "sha256-YFpZNhndB4nQYs0mNwoYog1b1cGL9LjWUYTiiHQ2ps8=";
+    rev = "2d3f4af24fe86d189e1e21f51a0a3bb8e52a8771";
+    hash = "sha256-+EHxKHQNn+kMB/9Y4wjzePeagxXhpusYbZzw5MFYg7I=";
   };
 
   installPhase = ''
