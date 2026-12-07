From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/doc/manual: added entry to rl-2705
Date: Mon, 07 Dec 2026 12:51:08 +0000
Message-ID: <598753.patch.b71061a5346b@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/b71061a5346bf417ec0a0dab4de0fdfb2e14211e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json                   | 6 ++++++
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..568a9137bc3f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -3112,5 +3112,11 @@
   ],
   "module-services-falco-best-practices": [
     "index.html#module-services-falco-best-practices"
+  ],
+  "module-system-tmpfiles-backends": [
+    "index.html#module-system-tmpfiles-backends"
+  ],
+  "module-system-tmpfiles-backends-examples": [
+    "index.html#module-system-tmpfiles-backends-examples"
   ]
 }
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..9bcef14a6c30 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -92,3 +92,5 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- `system.tmpfiles.<name>.enable` has been added to enable tmpfile generation backend switchability.
