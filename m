From: "Leigh Perry (SYD)" <Leigh.Perry@foxtel.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 268.0.0 -> 281.0.0
Date: Fri, 21 Feb 2020 05:51:07 +0000
Message-ID: <80692.patch.37f819ec2ea6@nixpkgs.nixlore.dev>
In-Reply-To: <80692@nixpkgs.nixlore.dev>
References: <80692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80692/commits/37f819ec2ea678b00a2bf7bfded98c8e7f47dcb2
X-GitHub-Login: leigh-perry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 326d15a9318e..2d186b944d43 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -32,7 +32,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "google-cloud-sdk";
-  version = "268.0.0";
+  version = "281.0.0";
 
   src = fetchurl (sources "${pname}-${version}" stdenv.hostPlatform.system);
 
