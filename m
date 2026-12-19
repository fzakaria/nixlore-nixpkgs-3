From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio: 3.13.1 -> 3.14.1
Date: Sat, 19 Dec 2026 11:42:33 +0000
Message-ID: <604616.patch.fc973fcd1af3@nixpkgs.nixlore.dev>
In-Reply-To: <604616@nixpkgs.nixlore.dev>
References: <604616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604616/commits/fc973fcd1af3e4959b8c19b6334b3759a867a0f4
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wealthfolio/wealthfolio/releases/tag/v3.14.1
---
 pkgs/by-name/we/wealthfolio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
index 5302643a4af4..bd9a71ae41e9 100644
--- a/pkgs/by-name/we/wealthfolio/package.nix
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -21,20 +21,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wealthfolio";
-  version = "3.13.1";
+  version = "3.14.1";
 
   src = fetchFromGitHub {
     owner = "wealthfolio";
     repo = "wealthfolio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GqtobbhoBJjvD4UNiY75QlkaLf3HNZzGQqtqsbacOuo=";
+    hash = "sha256-INPVJxQyPSxJOwSoksgbrv4NTLXHYwyFByaUIrNO39w=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) src pname version;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-2jkFdZ8p5qmDSRB6DWvmuUKV5A4YsH/B/XmFOy289Lk=";
+    hash = "sha256-a32GgywW9Krzo7AFkowg9kaO2M23utAC3y/cDsWSBP8=";
   };
 
   cargoRoot = ".";
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-7dX4ObWiFACy22+4N8kz6vgo/XyM3fyiV3trYLThv9E=";
+    hash = "sha256-ZQQbYb4FfBBSaI5V+lT4IXZR53+OX2rucvw4/1p/5sM=";
   };
 
   nativeBuildInputs = [
