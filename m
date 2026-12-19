From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linux_7_3: 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 14:20:09 +0000
Message-ID: <604679.patch.2afd305f5f9b@nixpkgs.nixlore.dev>
In-Reply-To: <604679@nixpkgs.nixlore.dev>
References: <604679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604679/commits/2afd305f5f9b6e2c40e115e9b0abef14a1306505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2efe77e73790bb06d1cc9398183fe115a0702e1)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index e930e132d529..212038682a41 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "7.3": {
-        "version": "7.3.9",
-        "hash": "sha256-C042r/po3P6F/uRXXhdgBg+/XUexeU1j+VCcGl3MNK4=",
+        "version": "7.3.10",
+        "hash": "sha256-QtDpenVz83e5jzcraaccTnVRyWlJN5FxNPB21JYQMKE=",
         "lts": false
     }
 }
