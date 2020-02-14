From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/StevenBlack-hosts: clarified whitelist's description
Date: Fri, 14 Feb 2020 13:11:22 +0000
Message-ID: <80113.patch.60a687b9d5a7@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/60a687b9d5a7f97ee49d527691b55ce123826f2d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/StevenBlack-hosts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index 88a5be6c1b28..cf825620f067 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -19,7 +19,7 @@ with lib;
 
     };
     whitelist = mkOption {
-      description = "List of hosts to allow";
+      description = "List of hosts to allow,one host per line.";
       default = "";
       type = types.lines;
 
