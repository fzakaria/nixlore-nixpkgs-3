From: "baroncharlus" <baroncharlus@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] networking/stubby.nix: cleaning errant comments
Date: Tue, 10 Apr 2018 01:59:33 +0000
Message-ID: <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667/commits/16fbe8a0d24d77cbb7a71693ed1c1835551eaf81
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stubby.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index 1c1726e45bd7..3fbf6eb60e9d 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -10,7 +10,7 @@ let
 
   # By default, the recursive resolvers maintained by the getdns
   # project itself are enabled. More information about both getdns's servers,
-  # # as well as third party options for upstream resolvers, can be found here:
+  # as well as third party options for upstream resolvers, can be found here:
   # https://dnsprivacy.org/wiki/display/DP/DNS+Privacy+Test+Servers
   #
   # You can override these values by supplying a yaml-formatted array of your
