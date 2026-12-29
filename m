From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rublk: 0.3.0 -> 0.3.1
Date: Tue, 29 Dec 2026 15:08:40 +0000
Message-ID: <608964.patch.6da5f6171e39@nixpkgs.nixlore.dev>
In-Reply-To: <608964@nixpkgs.nixlore.dev>
References: <608964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608964/commits/6da5f6171e39c4cd0a7b89aa551fe5feeee3a424
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rublk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rublk/package.nix b/pkgs/by-name/ru/rublk/package.nix
index be89601c17c7..2b359b6a6acf 100644
--- a/pkgs/by-name/ru/rublk/package.nix
+++ b/pkgs/by-name/ru/rublk/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rublk";
-  version = "0.3.0";
+  version = "0.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ublk-org";
     repo = "rublk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6N/hUSR7wuKfAqxnD+kijAXlnopoiUoyCGy+Z7l+VTM=";
+    hash = "sha256-ojDCctpJuqdkjLt2Vl2OCqkEgWvUDfq19EQg3I6vCkE=";
   };
 
-  cargoHash = "sha256-iplpZzjXFp5dzHvxVSf6Wsr2YNrZ5i3aDHD1n3drBq8=";
+  cargoHash = "sha256-pst6vExEnC7MZrgm1EmF9PcDNEzJmQu+BiwXtcYz9Mg=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
