From: "Urban Skudnik" <urban.skudnik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update provider
Date: Wed, 03 Jul 2019 18:48:14 +0000
Message-ID: <64260.patch.a98e4248b948@nixpkgs.nixlore.dev>
In-Reply-To: <64260@nixpkgs.nixlore.dev>
References: <64260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64260/commits/a98e4248b9488725ec1e59e79b08152c1e8a0d1a
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matchbox changed owners on github
---
 .../networking/cluster/terraform-providers/providers.txt        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.txt b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
index 3352fb79f1e7..286e3d6efe04 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.txt
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
@@ -10,7 +10,7 @@
 terraform-providers terraform-provider- terraform-provider-\\(azure-classic\\|scaffolding\\)
 
 # include terraform-provider-matchbox
-coreos/terraform-provider-matchbox
+poseidon/terraform-provider-matchbox
 
 # include terraform-provider-nixos
 tweag/terraform-provider-nixos
