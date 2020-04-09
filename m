From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/k3s: add option description
Date: Thu, 09 Apr 2020 07:55:32 +0000
Message-ID: <84783.patch.b1e1ae04cc4f@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783/commits/b1e1ae04cc4f82aec24098c04f246a9d52b32f91
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 1975da17b1d9..c046bf9121da 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -14,8 +14,7 @@ in
       default = pkgs.k3s;
       defaultText = "pkgs.k3s";
       example = literalExample "pkgs.k3s";
-      description = ''
-      '';
+      description = "Package that should be used for k3s";
     };
 
     role = mkOption {
