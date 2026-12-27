From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubash: 1.5.7 -> 1.5.9
Date: Sun, 27 Dec 2026 05:35:54 +0000
Message-ID: <607928.patch.793ca23a6325@nixpkgs.nixlore.dev>
In-Reply-To: <607928@nixpkgs.nixlore.dev>
References: <607928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607928/commits/793ca23a6325a97538c907f42727b725cae96f3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rubash/package.nix b/pkgs/by-name/ru/rubash/package.nix
index 8e10af46a613..433754badc56 100644
--- a/pkgs/by-name/ru/rubash/package.nix
+++ b/pkgs/by-name/ru/rubash/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rubash";
-  version = "1.5.7";
+  version = "1.5.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "unixwin";
     repo = "rubash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kZ9saGQdUq6b811wx+Euc8W7WTFmhGJEoNKpn2yYRcg=";
+    hash = "sha256-VRo+wWK39HCEjnjlPeTwUQx5/k91FgOOP8m53qyiKZM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-YhH8L2eCQLqY3ijQWNGyHBauekI6RsIEMuqEpH+DyUs=";
+  cargoHash = "sha256-9MOp93T1CW1i7a3CArz0LwzhwhLXgodg16VahPJWVzw=";
 
   doCheck = false; # Tests are running too slow.
 
