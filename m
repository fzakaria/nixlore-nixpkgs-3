From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] php85: 8.5.13 -> 8.5.14
Date: Thu, 17 Dec 2026 14:46:33 +0000
Message-ID: <603800.patch.e6fdc283418d@nixpkgs.nixlore.dev>
In-Reply-To: <603800@nixpkgs.nixlore.dev>
References: <603800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603800/commits/e6fdc283418d841e2b5cc2fc40987bb4c779886c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.5.14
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

(cherry picked from commit cf109a23bd94101403518064dbdd5ad8b6e54086)
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index d4715f81c0ab..01bd5d7cfbdc 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -81,7 +81,7 @@ in
     hash = "sha256-sjqhvlt0YprWJP0BNlwOTfbYh4RzmD8zc0lDPvNJwfc=";
   };
   php85 = mkPhp {
-    version = "8.5.13";
-    hash = "sha256-R9UMNgFnhKSnHwGc17+inDHkvg3iLT+gYJWygKYpni8=";
+    version = "8.5.14";
+    hash = "sha256-WUYwOQMRtaVBTBCXYpDBx8zInf1lJ+qMqSh7ZkMJPFU=";
   };
 }
