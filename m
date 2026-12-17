From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] php83: 8.3.37 -> 8.3.38
Date: Thu, 17 Dec 2026 14:31:04 +0000
Message-ID: <603790.patch.0eef64b30046@nixpkgs.nixlore.dev>
In-Reply-To: <603790@nixpkgs.nixlore.dev>
References: <603790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603790/commits/0eef64b30046290046989b3e5630596f250280a6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index b5cf1d197ba6..a78226d3a4be 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -78,8 +78,8 @@ in
   # NOTE TO all contributors: from 2026-11 we no longer accept release candidates.
 
   php83 = mkPhp {
-    version = "8.3.37";
-    hash = "sha256-eDe0PNThjbXerCHubwCGbkd5pwXy5U+uqDyKbPVv0dg=";
+    version = "8.3.38";
+    hash = "sha256-wIU8RNzY6SrEfLqQg72FQ97nVyVtNf/ZB4HwC/QoNcc=";
   };
   php84 = mkPhp {
     version = "8.4.28";
