From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2026-12-04 -> 0-unstable-2026-12-16
Date: Thu, 17 Dec 2026 07:44:12 +0000
Message-ID: <603558.patch.dd82fc6fddd3@nixpkgs.nixlore.dev>
In-Reply-To: <603558@nixpkgs.nixlore.dev>
References: <603558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603558/commits/dd82fc6fddd3ed7367cfa7e1c37a0b7d9e3be7a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index ebc2c95e2df0..bbe6803e9210 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "d911e04ae5514dc526e6f45db140f55134d9de14";
-    hash = "sha256-dM6c01zkohel1Hlx5GxxxnE890SIKYE7rVZmfbpmppE=";
+    rev = "a2370b75088eb24f0c159e43f64ef2c97b9dabc9";
+    hash = "sha256-/dMKUII+xw7zkSZucU0HBmKr7k+6yjaSGtweKxPJ0dg=";
   };
 
   vendorHash = "sha256-Ejw5f5ulEcLHm4WYKatwA7FZ9lfdqZTOE3SdkaK6jYE=";
