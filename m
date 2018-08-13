From: "jpathy" <15735913+jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nextpnr: added to top-level
Date: Mon, 13 Aug 2018 06:10:59 +0000
Message-ID: <44970.patch.1680766a7f5c@nixpkgs.nixlore.dev>
In-Reply-To: <44970@nixpkgs.nixlore.dev>
References: <44970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44970/commits/1680766a7f5c18d117c7a598c8a86eba53113d4f
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77e96a9c24bd..e0a7b286edef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7015,6 +7015,8 @@ with pkgs;
   mozart-binary = callPackage ../development/compilers/mozart/binary.nix { };
   mozart = mozart-binary;
 
+  nextpnr = callPackage ../development/compilers/nextpnr { };
+  
   nim = callPackage ../development/compilers/nim { };
   nrpl = callPackage ../development/tools/nrpl { };
 
