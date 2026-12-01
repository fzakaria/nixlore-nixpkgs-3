From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/freshrss: add 27.05 release note
Date: Tue, 01 Dec 2026 06:25:56 +0000
Message-ID: <595963.patch.51c42f828885@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/51c42f8288850078f580c430887e81ec2e4d9d28
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062556.gWBqnoe59did8qAHnuPXd9S1FRXIITHcrCSBchwVK2o@z>

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..ac0f30a740e8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -154,3 +154,5 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- The FreshRSS NixOS module now supports Apache httpd and OpenID Connect authentication. OIDC can be enabled through the existing `services.freshrss.authType` option, with its settings configurable through the module.
