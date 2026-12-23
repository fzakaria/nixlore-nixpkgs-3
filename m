From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] linux_7_3: 7.3.10 -> 7.3.11
Date: Wed, 23 Dec 2026 11:31:35 +0000
Message-ID: <606368.patch.5d6c2c406c79@nixpkgs.nixlore.dev>
In-Reply-To: <606368@nixpkgs.nixlore.dev>
References: <606368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606368/commits/5d6c2c406c7997221e70435770e2d7fab2f41539
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 249dfb58c42b8214d4411615e5bf0c3d72e407e6)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 9b805e5ec50b..d3a073b3c397 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "7.3": {
-        "version": "7.3.10",
-        "hash": "sha256-QtDpenVz83e5jzcraaccTnVRyWlJN5FxNPB21JYQMKE=",
+        "version": "7.3.11",
+        "hash": "sha256-gROyLUDzuXEoPhNOXGZrOtfzh02cHpu8A1bKP/bPxl4=",
         "lts": false
     },
     "7.4": {
