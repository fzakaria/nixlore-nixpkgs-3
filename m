From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linux_7_3: 7.3.8 -> 7.3.9
Date: Mon, 14 Dec 2026 22:18:51 +0000
Message-ID: <602518.patch.5bfb3110ac1b@nixpkgs.nixlore.dev>
In-Reply-To: <602518@nixpkgs.nixlore.dev>
References: <602518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602518/commits/5bfb3110ac1b5aa4956aca53b9e9f6e714d704bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ee96028bbf3ec0f1b5d39439aabefbcd4bca3fa)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index f9e69cdff279..9b22490b2dd1 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "7.3": {
-        "version": "7.3.8",
-        "hash": "sha256-kuEY837JlxuyD5EUTMWQf6xK94mfYBCWgc4kYuDiLuw=",
+        "version": "7.3.9",
+        "hash": "sha256-C042r/po3P6F/uRXXhdgBg+/XUexeU1j+VCcGl3MNK4=",
         "lts": false
     }
 }
