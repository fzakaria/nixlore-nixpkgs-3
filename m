From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] php: default package php56 -> php70
Date: Thu, 31 Mar 2016 16:44:46 +0000
Message-ID: <14347.patch.3fbf7a318938@nixpkgs.nixlore.dev>
In-Reply-To: <14347@nixpkgs.nixlore.dev>
References: <14347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14347/commits/3fbf7a3189387e353f5a39b5d5465af187fe865c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9148bef349e6..1f5a751e7790 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5377,7 +5377,7 @@ in
 
   inherit (callPackages ../development/interpreters/perl {}) perl perl520 perl522;
 
-  php = php56;
+  php = php70;
 
   phpPackages = php56Packages;
 
