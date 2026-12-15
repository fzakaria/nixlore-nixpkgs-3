From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-web-server: 2.44.2 -> 2.44.4
Date: Tue, 15 Dec 2026 08:32:16 +0000
Message-ID: <602684.patch.6db1b31c5996@nixpkgs.nixlore.dev>
In-Reply-To: <602684@nixpkgs.nixlore.dev>
References: <602684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602684/commits/6db1b31c59969de20d5a20a98bd1be9e60083070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ced8e97e8ff0aa9231b5d63e381dc298125792b5)
---
 pkgs/by-name/st/static-web-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index 9c1ff9afbfed..5cb767c77bd3 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "static-web-server";
-  version = "2.44.2";
+  version = "2.44.4";
 
   src = fetchFromGitHub {
     owner = "static-web-server";
     repo = "static-web-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jCIYDYB/6Kc+kksArEcHi3WmknqMiN7SRrdXlYQVewY=";
+    hash = "sha256-R8XTmbsYF11JGoIOOp575hy0J/mD/1Ou5eYLSyVfcL0=";
   };
 
-  cargoHash = "sha256-+JRqpgNk53aITS1hEMnmSIet1Lga3rUBK5IQbAyuNZg=";
+  cargoHash = "sha256-Inu6B415lHVfzv7pW3bfRSx3QXJoKnZ7HWpXXPrCS5o=";
 
   nativeBuildInputs = [ pkg-config ];
 
