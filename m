From: "Gleb Osotov" <34625367+glebosotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-cloud: 1.46.0 -> 1.59.0
Date: Sat, 26 Dec 2026 18:20:33 +0000
Message-ID: <607722.patch.96423fa832a6@nixpkgs.nixlore.dev>
In-Reply-To: <607722@nixpkgs.nixlore.dev>
References: <607722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607722/commits/96423fa832a662bddb2661ad5caaf9e3b7c00388
X-GitHub-Login: glebosotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-cloud/sources.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-cloud/sources.json b/pkgs/by-name/ya/yandex-cloud/sources.json
index c134de9a84e7..302891aefd6a 100644
--- a/pkgs/by-name/ya/yandex-cloud/sources.json
+++ b/pkgs/by-name/ya/yandex-cloud/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "1.46.0",
+  "version": "1.59.0",
   "binaries": {
     "aarch64-darwin": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.46.0/darwin/arm64/yc",
-      "hash": "sha256-1dP2DEKOynQ60+bY/efPQsoN/pv/VaYDqSLgOYdLqmE="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.59.0/darwin/arm64/yc",
+      "hash": "sha256-SKSkSvIrAJ0h7jkPvzz5fNwR1hn9Nr0FsztiNG2z1fQ="
     },
     "aarch64-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.46.0/linux/arm64/yc",
-      "hash": "sha256-fqlI2cZPRL35rCH5oLXRzy47jetcMoVYB+wNQ6gnwh8="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.59.0/linux/arm64/yc",
+      "hash": "sha256-5Mw6afbw7opN0RjPQ+ZK0vJj5uTKMNX5sgKPNRVTAm8="
     },
     "i686-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.46.0/linux/386/yc",
-      "hash": "sha256-hcWPzrLNADuod5esMGV6oC6p9WEFT9xG2WbkUNyrD4s="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.59.0/linux/386/yc",
+      "hash": "sha256-vXhfp6mUTz3ws9yi9dpagvO7lPIbHo1mn48k6/F2Ea8="
     },
     "x86_64-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.46.0/linux/amd64/yc",
-      "hash": "sha256-9v3YYz4FWugJslTHv+Pv920FhgTMVmxenaFccl109AE="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.59.0/linux/amd64/yc",
+      "hash": "sha256-u+YBaN8kAVocfk3TLZKPhxiGXbyv8J2m0sidZD9MivU="
     }
   }
 }
