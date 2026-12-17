From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] php83: 8.3.37 -> 8.3.38
Date: Thu, 17 Dec 2026 14:49:50 +0000
Message-ID: <603803.patch.d67acffcb8c9@nixpkgs.nixlore.dev>
In-Reply-To: <603803@nixpkgs.nixlore.dev>
References: <603803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603803/commits/d67acffcb8c9e754887eb9cc6dba09e3150ebb03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.3.38

Fixes the following vulns:
* GHSA-6mvj-rw88-vq2q
* GHSA-q3c8-9r63-7m6r
* GHSA-626f-5vcj-8h2p
* GHSA-2cjx-4p9f-p5vq
* GHSA-q8fm-p8fx-h6r6
* GHSA-2pc2-jj6q-5rph
* GHSA-588p-2r25-9crr
* GHSA-72xx-jh52-448m
* GHSA-846w-7xwm-8x7c
* GHSA-jh9v-8282-q3w8
* GHSA-8mvj-9vcm-2r68
* GHSA-m3cq-rxj5-32q9
* GHSA-2j6r-mvv5-p6pf
* GHSA-8w5p-3fr7-83xp
* GHSA-m3cg-vcm6-v2vc

(cherry picked from commit c41623606f3e275300fd595f3272f00c54129ba4)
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
