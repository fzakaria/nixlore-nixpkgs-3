From: "Richard Lupton" <richard.lupton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 15:51:25 +0000
Message-ID: <21075.patch.0a8409855558@nixpkgs.nixlore.dev>
In-Reply-To: <21075@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075/commits/0a8409855558a895699dcd076604ec5e33ad578c
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed package name to kubernetes-helm.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea0457d9cb0f..be30875f1377 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13341,7 +13341,7 @@ in
 
   hello = callPackage ../applications/misc/hello { };
 
-  kubernetes_helm = callPackage ../applications/networking/cluster/helm { };
+  kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
 
   helmholtz = callPackage ../applications/audio/pd-plugins/helmholtz { };
 
