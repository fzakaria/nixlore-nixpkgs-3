From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubernetes: update versions
Date: Sun, 11 Aug 2019 22:11:50 +0000
Message-ID: <66496.patch.d89a311678b1@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496/commits/d89a311678b1f1cc7abd728c06d062f1465c97b9
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discuss.kubernetes.io/t/security-release-of-kubernetes-v1-15-3-v1-14-6-v1-13-10-cve-2019-9512-and-cve-2019-9514/7596
---
 .../networking/cluster/kubernetes/versions.json      | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/versions.json b/pkgs/applications/networking/cluster/kubernetes/versions.json
index 46e9e52b9ed9..2514ee783a50 100644
--- a/pkgs/applications/networking/cluster/kubernetes/versions.json
+++ b/pkgs/applications/networking/cluster/kubernetes/versions.json
@@ -1,15 +1,15 @@
 [
   {
-    "version": "1.15.2",
-    "sha256": "05sixqs3wj10yzxhrh8qn7q6pabhvnkgdhwq8vvkd4h758pnr1hh"
+    "version": "1.15.3",
+    "sha256": "0vamr7m8i5svmvb0z01cngv3sffdfjj0bky2zalm7cfnapib8vz1"
   },
   {
-    "version": "1.14.5",
-    "sha256": "1a0ab7fm02yci6fd72z888c01695jsj2k5vxk4pywxrd8xhszvzy"
+    "version": "1.14.6",
+    "sha256": "09ahcp4qmc44ydccf5x3g5v1dxcrm4h74p6r5vjl6r2vqb8d837f"
   },
   {
-    "version": "1.13.9",
-    "sha256": "0dnwxd38ixl5czv2g1qix3gfxmyh2ig0zbalgvc3lq9c57wd0yg8"
+    "version": "1.13.10",
+    "sha256": "0x9blsc0pn77aiaaws45r1531jl29psgljq0l67kpw0bgppg5y7w"
   },
   {
     "version": "1.12.10",
