From: "j-keck" <jhyphenkeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: add missing 'nixos-container update' in usage
Date: Sat, 24 Jan 2015 19:43:09 +0000
Message-ID: <5936.patch.611a21a91956@nixpkgs.nixlore.dev>
In-Reply-To: <5936@nixpkgs.nixlore.dev>
References: <5936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5936/commits/611a21a91956b050932797ed232315c61f73e2a9
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * in nixos-container.pl the mode 'update' is missing in the usage
---
 nixos/modules/virtualisation/nixos-container.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/nixos-container.pl b/nixos/modules/virtualisation/nixos-container.pl
index 9ae5331786cc..a94501ea3426 100644
--- a/nixos/modules/virtualisation/nixos-container.pl
+++ b/nixos/modules/virtualisation/nixos-container.pl
@@ -22,6 +22,7 @@ Usage: nixos-container list
        nixos-container start <container-name>
        nixos-container stop <container-name>
        nixos-container status <container-name>
+       nixos-container update <container-name> [--config <string>]
        nixos-container login <container-name>
        nixos-container root-login <container-name>
        nixos-container run <container-name> -- args...
