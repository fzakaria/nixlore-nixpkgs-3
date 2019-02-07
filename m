From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hetzner-kube: pname cleanup
Date: Thu, 07 Feb 2019 17:09:30 +0000
Message-ID: <55403.patch.3c3ccaed81e0@nixpkgs.nixlore.dev>
In-Reply-To: <55403@nixpkgs.nixlore.dev>
References: <55403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55403/commits/3c3ccaed81e0e3e3daa367b7d6599b4e17066649
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/hetzner-kube/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
index 1bdda52f172e..2c7d9c1d5a15 100644
--- a/pkgs/applications/networking/cluster/hetzner-kube/default.nix
+++ b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
@@ -1,7 +1,6 @@
 { lib, buildGoPackage, fetchFromGitHub, ... }:
 
 buildGoPackage rec {
-  name = "${pname}-${version}";
   pname = "hetzner-kube";
   version = "0.3.2-rc1";
 
