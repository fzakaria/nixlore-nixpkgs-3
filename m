From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 29.10.1 -> 29.10.2
Date: Mon, 21 Dec 2026 22:13:30 +0000
Message-ID: <605740.patch.db39cc37b50d@nixpkgs.nixlore.dev>
In-Reply-To: <605740@nixpkgs.nixlore.dev>
References: <605740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605740/commits/db39cc37b50d531f171a47666636432214178240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b37a8c6bae023d925a2299937acc3e4a7944062e)
---
 pkgs/applications/virtualization/docker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 9e6115bf810a..df1462b54a76 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -440,18 +440,18 @@ in
 
   docker_29 =
     let
-      version = "29.10.1";
+      version = "29.10.2";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-bTOrXDoN+wGCIsPyglxQby9Ix7E7HW+/tzo1MRLvjxE=";
+      cliHash = "sha256-ajyh8IE1KxnjL4xyJMMfYwX/tr6ag8DWTCwvT8LDCHI=";
       mobyRev = "docker-v${version}";
-      mobyHash = "sha256-Eww36dviOrGxWTY4t66eEvGc4bONzr3Y/o22lKI6yhU=";
+      mobyHash = "sha256-ysM/5MCuHUp//88FkBl2ce/HthSucrCENTLAmSfbvl0=";
       runcRev = "v1.5.3";
       runcHash = "sha256-4BbLZtIjX1UXDHTbi5dH9MhtGmGDVTzMztOiIZolrZk=";
-      containerdRev = "v2.4.2";
-      containerdHash = "sha256-RP1qn/dlfVCAwe3ZxASStzGZmuYwdUVwfPGG8XByNNk=";
+      containerdRev = "v2.4.3";
+      containerdHash = "sha256-LbxuYewsHj1FA9/UHM8eo9cVycN3fZo+t0tc7KYMdO0=";
       tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
       tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
     };
