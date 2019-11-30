From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulp: add top-level alias for nodePackages.pulp
Date: Sat, 30 Nov 2019 08:39:00 +0000
Message-ID: <74727.patch.5a6165f5c495@nixpkgs.nixlore.dev>
In-Reply-To: <74727@nixpkgs.nixlore.dev>
References: <74727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727/commits/5a6165f5c49599d491d5ea47189564856d9905f3
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 275b2e6768b7..7798594670a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8146,6 +8146,8 @@ in
 
   spago = haskell.lib.justStaticExecutables haskellPackages.spago;
 
+  pulp = nodePackages.pulp;
+
   tacacsplus = callPackage ../servers/tacacsplus { };
 
   tamarin-prover =
