From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/doc: added wezterm release notes nixos/doc: added wezterm release notes
Date: Wed, 09 Dec 2026 10:45:52 +0000
Message-ID: <599780.patch.6cf77dbc4dd0@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/6cf77dbc4dd019198681d0139c1643479e7bbe9d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..d0a2c3a6ceee 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,9 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [Wezterm](https://wezterm.org/) is a powerful cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust. Available as [programs.wezterm](#opt-programs.wezterm.enable).
+
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
