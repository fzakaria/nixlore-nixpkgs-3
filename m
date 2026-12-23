From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_7_3: 7.3.10 -> 7.3.11
Date: Wed, 23 Dec 2026 11:22:56 +0000
Message-ID: <606362.patch.3afc42b5b813@nixpkgs.nixlore.dev>
In-Reply-To: <606362@nixpkgs.nixlore.dev>
References: <606362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606362/commits/3afc42b5b81333ad25371c710d26656aeade6bd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 249dfb58c42b8214d4411615e5bf0c3d72e407e6)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 88bea95f31b1..58453a27ae40 100644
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
     }
 }
