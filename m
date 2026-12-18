From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.yank: add naderhaj to maintainers
Date: Fri, 18 Dec 2026 10:38:37 +0000
Message-ID: <604144.patch.af0468c6cf82@nixpkgs.nixlore.dev>
In-Reply-To: <604144@nixpkgs.nixlore.dev>
References: <604144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604144/commits/af0468c6cf825154c8010fa76a7f5a01ae833fd7
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index fd3dd8ad4357..715f7bd5f6a2 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1325,6 +1325,7 @@ in
     };
     meta = {
       homepage = "https://github.com/tmux-plugins/tmux-yank";
+      maintainers = with lib.maintainers; [ naderhaj ];
     };
   };
 
