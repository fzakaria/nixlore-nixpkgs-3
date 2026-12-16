From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.yank: 2.3.0-unstable-2023-07-19 -> 2.3.0
Date: Wed, 16 Dec 2026 06:54:16 +0000
Message-ID: <603086.patch.6503de84f261@nixpkgs.nixlore.dev>
In-Reply-To: <603086@nixpkgs.nixlore.dev>
References: <603086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603086/commits/6503de84f2616ec7164e5d4bc489743c28c690f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216065416.qM6RErKzh0vuN8UXA1s9V1K32gO0TQi1DI237Nv41BM@z>

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index fd3dd8ad4357..1016ff9c2b81 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1316,7 +1316,7 @@ in
 
   yank = mkTmuxPlugin {
     pluginName = "yank";
-    version = "2.3.0-unstable-2023-07-19";
+    version = "2.3.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-yank";
