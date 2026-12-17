From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261212083538 -> 20261229083857
Date: Thu, 17 Dec 2026 08:32:13 +0000
Message-ID: <603577.patch.419c5a51bd53@nixpkgs.nixlore.dev>
In-Reply-To: <603577@nixpkgs.nixlore.dev>
References: <603577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603577/commits/419c5a51bd53d2553afd95e0e127333d96cacc52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index e0cdb811f11d..d63b93d29d4e 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261212083538";
+    version = "20261229083857";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-GjyGmmZgaBINC/8mNL1td811xnJznCaFIhKFnUaxlKQ=";
+      hash = "sha256-zrSICTb/urix3QvFsH0RNle9NZ4nytKQ+iWZ0aygk70=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     __structuredAttrs = true;
