From: "baroncharlus" <baroncharlus@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] networking/stubby.nix: fixing missing linebreak in comments
Date: Tue, 10 Apr 2018 01:59:32 +0000
Message-ID: <38667.patch.ecbac60216e6@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667/commits/ecbac60216e62ba4df0ffc2f26a37bc872b56693
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stubby.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index 7594a1c19467..1c1726e45bd7 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -9,7 +9,8 @@ let
   listeners = concatMapStringsSep "\n  " (x: "- ${x}") cfg.listenAddresses;
 
   # By default, the recursive resolvers maintained by the getdns
-  # project itself are enabled. More information about both getdns's servers, # as well as third party options for upstream resolvers, can be found here:
+  # project itself are enabled. More information about both getdns's servers,
+  # # as well as third party options for upstream resolvers, can be found here:
   # https://dnsprivacy.org/wiki/display/DP/DNS+Privacy+Test+Servers
   #
   # You can override these values by supplying a yaml-formatted array of your
