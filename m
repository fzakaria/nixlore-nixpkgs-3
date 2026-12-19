From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linux_6_18: 6.18.68 -> 6.18.69
Date: Sat, 19 Dec 2026 14:20:18 +0000
Message-ID: <604680.patch.6bee1255e0d6@nixpkgs.nixlore.dev>
In-Reply-To: <604680@nixpkgs.nixlore.dev>
References: <604680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604680/commits/6bee1255e0d66d0e951cd891f033ce64378d3725
X-GitHub-Login: nixpkgs-ci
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
