From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261212083538 -> 20261216140025
Date: Thu, 17 Dec 2026 08:32:13 +0000
Message-ID: <603577.patch.e3df26fb5f9c@nixpkgs.nixlore.dev>
In-Reply-To: <603577@nixpkgs.nixlore.dev>
References: <603577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603577/commits/e3df26fb5f9c671363a4f84b267c49762a943872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index e0cdb811f11d..ae25cd038c79 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261212083538";
+    version = "20261216140025";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-GjyGmmZgaBINC/8mNL1td811xnJznCaFIhKFnUaxlKQ=";
+      hash = "sha256-C9bnPvWOEuPG6FAESg4m2a2v+W8B1aG9l8eu0JyYQ5E=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     __structuredAttrs = true;
