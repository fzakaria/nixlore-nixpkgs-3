From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/freshrss: add 27.05 release note
Date: Tue, 01 Dec 2026 06:25:56 +0000
Message-ID: <595963.patch.b15f067a44a9@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/b15f067a44a9887dd30b4c656a6c163eefaef04e
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062556.f-cso1F28U76SicFRkJcs-Ipkn6IeyjyFnu5waZFT5c@z>

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..ec55b1a17b9e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -30,3 +30,5 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
+
+- The FreshRSS NixOS module now supports Apache httpd and OpenID Connect authentication. OIDC can be enabled through the existing `services.freshrss.authType` option, with its settings configurable through the module.
