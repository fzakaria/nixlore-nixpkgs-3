From: "Nikhil Singh" <nikhil@semi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.minimal-tmux-status: 0-unstable-2026-09-07 -> 0-unstable-2026-10-30
Date: Wed, 30 Dec 2026 13:07:01 +0000
Message-ID: <609420.patch.58b3f44ed1c6@nixpkgs.nixlore.dev>
In-Reply-To: <609420@nixpkgs.nixlore.dev>
References: <609420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609420/commits/58b3f44ed1c679f42a3e3375226bf1e300e9b18e
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resets window-status-current-style, which tmux 3.8 defaults to underscore
(underlines the active window pill).

Diff: https://github.com/semi710/minimal-tmux-status/compare/4e6fa27...55476bf

Assisted-by: OpenCode (glm-latest)
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 715f7bd5f6a2..35e220b10db5 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -522,12 +522,12 @@ in
   minimal-tmux-status = mkTmuxPlugin {
     pluginName = "minimal-tmux-status";
     rtpFilePath = "minimal.tmux";
-    version = "0-unstable-2026-09-07";
+    version = "0-unstable-2026-10-30";
     src = fetchFromGitHub {
       owner = "semi710";
       repo = "minimal-tmux-status";
-      rev = "4e6fa277e6e3aa0bd7849012ecd6b70258627920";
-      hash = "sha256-4JE+08Ppb/OcIWKWeH0mjp7bO2SCosVHWTJ/fEwt1QU=";
+      rev = "55476bf82e57002d4790754321fe8c87cd6829f0";
+      hash = "sha256-M21OnqXAFQ+L6kdnsf8Eu/ELvJk0blXpZfNsJw2P3VE=";
     };
     meta = {
       description = "Minimal tmux status line plugin with prefix key indicator";
