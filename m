From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/cluster/terraform-docs/default.nix
Date: Wed, 05 Dec 2018 17:35:06 +0000
Message-ID: <51579.patch.64c579fae711@nixpkgs.nixlore.dev>
In-Reply-To: <51579@nixpkgs.nixlore.dev>
References: <51579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51579/commits/64c579fae7112ac3ed2181e796eab3f97164031d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: zimbatm <zimbatm@zimbatm.com>
---
 pkgs/applications/networking/cluster/terraform-docs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
index fe0495a9b9cf..c483ad0e2242 100644
--- a/pkgs/applications/networking/cluster/terraform-docs/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-docs/default.nix
@@ -18,7 +18,7 @@ buildGoPackage rec {
   '';
 
   meta = with lib; {
-    description = "A utility to generate documentation from Terraform modules in various output formats.";
+    description = "A utility to generate documentation from Terraform modules in various output formats";
     homepage = "https://${goPackagePath}/";
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
