From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] default.nix: change upgrade instructions link
Date: Fri, 01 Jul 2016 04:07:48 +0000
Message-ID: <16634.patch.3cec655386c1@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634/commits/3cec655386c15e6346bdc0bfaf991a51f4309f9c
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/default.nix b/default.nix
index c384a5bb6946..ba7a34464b58 100644
--- a/default.nix
+++ b/default.nix
@@ -2,7 +2,7 @@ let requiredVersion = import ./lib/minver.nix; in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
-  abort "This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs"
+  abort "This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade! See https://nixos.org/nixpkgs/manual/#upgrading-nix"
 
 else
 
