From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/rl-27.05: document Dux Edit addition
Date: Sat, 19 Dec 2026 09:40:18 +0000
Message-ID: <604582.patch.68368f18fe4b@nixpkgs.nixlore.dev>
In-Reply-To: <604582@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582/commits/68368f18fe4b0d97cbd7c76a5880a7f345a31771
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 40b8ceebaec2..c0f3ccf31347 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,10 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Dux Edit](https://github.com/duxlabs-dev/dux-edit), a text and document editor for Wayland.
+  Available as [programs.dux-edit](#opt-programs.dux-edit.enable).
+  By default, the module enables Polkit and the setuid `pkexec` wrapper so you can open and save files as an administrator.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
