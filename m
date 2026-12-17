From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rublk: 0.2.19 -> 0.3.0
Date: Thu, 17 Dec 2026 08:48:15 +0000
Message-ID: <603589.patch.a48c995908b4@nixpkgs.nixlore.dev>
In-Reply-To: <603589@nixpkgs.nixlore.dev>
References: <603589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603589/commits/a48c995908b4afe1bed47d4010ec4a3738ec50f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rublk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rublk/package.nix b/pkgs/by-name/ru/rublk/package.nix
index 28042614bd1f..be89601c17c7 100644
--- a/pkgs/by-name/ru/rublk/package.nix
+++ b/pkgs/by-name/ru/rublk/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rublk";
-  version = "0.2.19";
+  version = "0.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ublk-org";
     repo = "rublk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1fVxfVB7wg8INsqe+DNRzOz4MAD+/QXDGzlqhbCFSBk=";
+    hash = "sha256-6N/hUSR7wuKfAqxnD+kijAXlnopoiUoyCGy+Z7l+VTM=";
   };
 
-  cargoHash = "sha256-rWE6eAUup5W5MEYiZ8MbBzSoyo8IqtiFVGQcnSH8WCo=";
+  cargoHash = "sha256-iplpZzjXFp5dzHvxVSf6Wsr2YNrZ5i3aDHD1n3drBq8=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
