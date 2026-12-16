From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.sensible: 3.0.0-unstable-2022-08-14 -> 3.0.0
Date: Wed, 16 Dec 2026 06:06:32 +0000
Message-ID: <603072.patch.e682f3611d3c@nixpkgs.nixlore.dev>
In-Reply-To: <603072@nixpkgs.nixlore.dev>
References: <603072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603072/commits/e682f3611d3c1a16835dbe9fa8c62c722d506d97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index fd3dd8ad4357..548c721692e2 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -853,7 +853,7 @@ in
 
   sensible = mkTmuxPlugin {
     pluginName = "sensible";
-    version = "3.0.0-unstable-2022-08-14";
+    version = "3.0.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-sensible";
