From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] datagrip: 2026.3.0.1 -> 2026.3.2
Date: Fri, 01 Jan 2027 09:53:24 +0000
Message-ID: <610097.patch.492a4ffea9c1@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/492a4ffea9c1a7e5e6d8ed08d228a26121a53732
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following CVEs:

- CVE-2026-154229
- CVE-2026-152687
- CVE-2026-152702

(cherry picked from commit c88c23cc8e0bb5c9a1e4044cf765a439fea774f6)
---
 pkgs/by-name/da/datagrip/version.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/da/datagrip/version.json b/pkgs/by-name/da/datagrip/version.json
index c788b4b4613a..4807187f977e 100644
--- a/pkgs/by-name/da/datagrip/version.json
+++ b/pkgs/by-name/da/datagrip/version.json
@@ -1,18 +1,18 @@
 {
-  "version": "2026.3.0.1",
-  "buildNumber": "263.7307.336",
+  "version": "2026.3.2",
+  "buildNumber": "263.9005.88",
   "urls": {
     "x86_64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1.tar.gz",
-      "hash": "sha256-WLamC3kfTlm7J+yS7UsJgVpyxUhipFZ0m5Yzrmh5V7c="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2.tar.gz",
+      "hash": "sha256-Ba23J6jo/A7XRsDimRUAvDLvKNUmoFAYEK6E2PI+mT4="
     },
     "aarch64-linux": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1-aarch64.tar.gz",
-      "hash": "sha256-grjwZ+luYH+QGJvAaJWQGkGVbUT8UNwC2ZlMTyhOtKc="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2-aarch64.tar.gz",
+      "hash": "sha256-LKXUlCUl2tM6rZ3ZxGPziJW0zWLyPTZZ8S+ri04knPY="
     },
     "aarch64-darwin": {
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.0.1-aarch64.dmg",
-      "hash": "sha256-pge/YltUumhGq9w7UCGnODEHB7sayk2V5q8YV+8NAvg="
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.3.2-aarch64.dmg",
+      "hash": "sha256-m9phfhFi9zS59ezFxg6okBTc+dJhhE+MOnbuZngyDQI="
     }
   }
 }
