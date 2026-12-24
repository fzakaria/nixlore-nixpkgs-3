From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serie: 0.11.2 -> 0.11.3
Date: Thu, 24 Dec 2026 13:42:07 +0000
Message-ID: <606919.patch.5667007e6c5d@nixpkgs.nixlore.dev>
In-Reply-To: <606919@nixpkgs.nixlore.dev>
References: <606919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606919/commits/5667007e6c5d5ee5216a6cced42905bcd3e1c1d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
index cd59ce767d32..fd50268d6f5a 100644
--- a/pkgs/by-name/se/serie/package.nix
+++ b/pkgs/by-name/se/serie/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "serie";
-  version = "0.11.2";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "serie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eaipcH3P0VXZKIYLR/bjHy0c5P3FEtntMrfobZL35yQ=";
+    hash = "sha256-8xdDLh7K+Td17oPx9rg0nVz/d1JII2CJitZDy0rQSgo=";
   };
 
-  cargoHash = "sha256-aP1fOSwm2EUHdyi6EZey4ssi9S9tdFBTIC5XOjAyaxQ=";
+  cargoHash = "sha256-QqSX+tbc0TF6iLDGV8JEx7J3UrMLbR0Ow7dHQDZPvGA=";
 
   nativeCheckInputs = [ gitMinimal ];
 
