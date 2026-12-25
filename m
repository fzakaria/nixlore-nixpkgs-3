From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-lts: 26.8.64.6-lts -> 26.8.76.5-lts
Date: Fri, 25 Dec 2026 16:57:24 +0000
Message-ID: <607295.patch.6f4d71dd7d39@nixpkgs.nixlore.dev>
In-Reply-To: <607295@nixpkgs.nixlore.dev>
References: <607295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607295/commits/6f4d71dd7d3974e8c7cbdac0b38780c0ac325fa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index 477efaa21b39..3ca7befc942d 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.64.6-lts";
-  rev = "a0a6baa08efd71dda7f457189229c2bc4a385d99";
-  hash = "sha256-jpuu+Xn+iHa6fw3K7jIMOyQ9OLdgFRxciUgsPFhlnwY=";
+  version = "26.8.76.5-lts";
+  rev = "496ecf803da20c9f05af4a3f435d30b8edd94801";
+  hash = "sha256-vyUkUQhG9C91Aj0Bai379Sb2trqR66XpXeiS5WX7XHk=";
   lts = true;
 }
