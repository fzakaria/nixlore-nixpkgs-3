From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pycharm: 2026.3.1 -> 2026.3.2
Date: Wed, 23 Dec 2026 21:29:35 +0000
Message-ID: <606647.patch.416bdb9a6ee8@nixpkgs.nixlore.dev>
In-Reply-To: <606647@nixpkgs.nixlore.dev>
References: <606647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606647/commits/416bdb9a6ee8c3d743ccdbcff64ba74a69751d3b
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following CVEs:

- CVE-2026-152705
- CVE-2026-152703
- CVE-2026-152688
- CVE-2026-152704
- CVE-2026-152686
---
 pkgs/by-name/py/pycharm/version.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/py/pycharm/version.json b/pkgs/by-name/py/pycharm/version.json
index 605fb0ec1b4b..141b38fc88f5 100644
--- a/pkgs/by-name/py/pycharm/version.json
+++ b/pkgs/by-name/py/pycharm/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.3.1",
-  "buildNumber": "263.8311.194",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.85",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/python/pycharm-2026.3.1.tar.gz",
-      "hash": "sha256-f3UuActG8tYoSTebope1klTe/RPtCSugOOMGlsEKb8Q="
+      "url": "https://download.jetbrains.com/python/pycharm-2026.3.2.tar.gz",
+      "hash": "sha256-lmqzaeZCbsniXAVYaz6F4wbuAoG/njuEL+zRomFZT/s="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/python/pycharm-2026.3.1-aarch64.tar.gz",
-      "hash": "sha256-FuuwVaDRuzqT9K8YfhbAS9otZ6EqPOWULoh7F91C1Yw="
+      "url": "https://download.jetbrains.com/python/pycharm-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-EabgOEs4I0V4HmyMiwFGNeVbj1c+s4guJVFkVgAvlhg="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/python/pycharm-2026.3.1-aarch64.dmg",
-      "hash": "sha256-UpdD1ld+OltofxbBJRwXyVV5YoPBJAxgoBtsu7SnWSU="
+      "url": "https://download.jetbrains.com/python/pycharm-2026.3.2-aarch64.dmg",
+      "hash": "sha256-jAJM1AjDe20pIVRxZeksc0yWHcSThZk4N5HjuNZJcxk="
     }
   }
 }
