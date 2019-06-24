From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-license: add meta.homepage
Date: Mon, 24 Jun 2019 09:38:58 +0000
Message-ID: <63728.patch.c46acba8b30a@nixpkgs.nixlore.dev>
In-Reply-To: <63728@nixpkgs.nixlore.dev>
References: <63728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63728/commits/c46acba8b30a29a91ce4c2d8cdb8c77d052f5558
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b95c4ce302ba7bb2cddcd3b33862e418ddc57ed8)
---
 pkgs/tools/package-management/cargo-license/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/cargo-license/default.nix b/pkgs/tools/package-management/cargo-license/default.nix
index e00a4023c926..70269b509cd8 100644
--- a/pkgs/tools/package-management/cargo-license/default.nix
+++ b/pkgs/tools/package-management/cargo-license/default.nix
@@ -16,6 +16,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Cargo subcommand to see license of dependencies";
+    homepage = "https://github.com/onur/cargo-license";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ basvandijk ];
     platforms = platforms.all;
