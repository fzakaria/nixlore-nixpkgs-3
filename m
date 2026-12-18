From: "GuilhermePSF" <guilhermepsf23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] souldew: enable __structuredAttrs
Date: Fri, 18 Dec 2026 23:31:05 +0000
Message-ID: <604445.patch.0a0e32134b20@nixpkgs.nixlore.dev>
In-Reply-To: <604445@nixpkgs.nixlore.dev>
References: <604445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604445/commits/0a0e32134b20bafe8b0be642da2336f609acd913
X-GitHub-Login: GuilhermePSF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/souldew/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/souldew/package.nix b/pkgs/by-name/so/souldew/package.nix
index a9a7141ac0cd..7940824d6680 100644
--- a/pkgs/by-name/so/souldew/package.nix
+++ b/pkgs/by-name/so/souldew/package.nix
@@ -13,6 +13,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "souldew";
   version = "3.3.2";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "souldewapp";
