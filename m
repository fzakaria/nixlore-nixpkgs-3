From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terraform: default to 0.10.x
Date: Sat, 19 Aug 2017 22:35:32 +0000
Message-ID: <28416.patch.bbde0de7c18c@nixpkgs.nixlore.dev>
In-Reply-To: <28416@nixpkgs.nixlore.dev>
References: <28416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28416/commits/bbde0de7c18c4391ae38756a443b59c84f5c019f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24846adc76e5..7db1616925b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18876,7 +18876,7 @@ with pkgs;
     terraform_0_9
     terraform_0_10;
 
-  terraform = terraform_0_9;
+  terraform = terraform_0_10;
 
   terraform-inventory = callPackage ../applications/networking/cluster/terraform-inventory {};
 
