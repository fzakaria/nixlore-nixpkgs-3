From: "Laure Tavard" <laure.tavard@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add package cdo in all-packages.nix
Date: Mon, 06 Feb 2017 15:02:37 +0000
Message-ID: <22496.patch.08f8e917aab1@nixpkgs.nixlore.dev>
In-Reply-To: <22496@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496/commits/08f8e917aab1b6c0ba9af435a937c40d3e70cfb0
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b94668c5542..8a0bf6dee6b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6729,6 +6729,8 @@ in
 
   cdk = callPackage ../development/libraries/cdk {};
 
+  cdo = callPackage ../development/libraries/cdo { };
+
   cimg = callPackage  ../development/libraries/cimg { };
 
   scmccid = callPackage ../development/libraries/scmccid { };
