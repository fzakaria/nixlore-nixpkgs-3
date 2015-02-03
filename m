From: "Lukas Lihotzki" <lukas.lihotzki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: Fix typo
Date: Tue, 03 Feb 2015 21:10:56 +0000
Message-ID: <6126.patch.c848d05de91b@nixpkgs.nixlore.dev>
In-Reply-To: <6126@nixpkgs.nixlore.dev>
References: <6126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6126/commits/c848d05de91b3adfb385f3b438f37ccc13ab0ad5
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index ddb0bd671dd1..4505c5ceb84f 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -61,7 +61,7 @@ let
           --set GITLAB_SHELL_SECRET_PATH "${cfg.stateDir}/config/gitlab_shell_secret"\
           --set GITLAB_HOST "${cfg.host}"\
           --set GITLAB_PORT "${toString cfg.port}"\
-          --set GITLAB_BACKUP_PATH"${cfg.backupPath}"\
+          --set GITLAB_BACKUP_PATH "${cfg.backupPath}"\
           --set RAILS_ENV "production"
     '';
   };
