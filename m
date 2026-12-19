From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] linux_6_18: 6.18.68 -> 6.18.69
Date: Sat, 19 Dec 2026 12:59:44 +0000
Message-ID: <604643.patch.b88286e70cc5@nixpkgs.nixlore.dev>
In-Reply-To: <604643@nixpkgs.nixlore.dev>
References: <604643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604643/commits/b88286e70cc5e27b471f4f0330f2edd0e3d590c4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a7c23c06585cf76a3b396708c56bee25a470fb1)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 212038682a41..fd3f576cd09a 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -20,8 +20,8 @@
         "lts": true
     },
     "6.18": {
-        "version": "6.18.68",
-        "hash": "sha256-nX9wSFLeZNMks1g948Y5diiV37SgDveIpxCaxlkeNAs=",
+        "version": "6.18.69",
+        "hash": "sha256-xpvErtpetB2LFQsqAZuf3d/7YobHcv9mMaiMH0LJOgQ=",
         "lts": true
     },
     "7.3": {
