From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] playwright-mcp: 0.0.84 -> 0.0.87
Date: Sat, 19 Dec 2026 13:41:36 +0000
Message-ID: <604659.patch.b3b4dd148aae@nixpkgs.nixlore.dev>
In-Reply-To: <604659@nixpkgs.nixlore.dev>
References: <604659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604659/commits/b3b4dd148aaef7e5ce69bcd0e38550c4d5ce8f85
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.85
https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.86
https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.87
---
 pkgs/by-name/pl/playwright-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
index cdee557b586f..0993adda5e05 100644
--- a/pkgs/by-name/pl/playwright-mcp/package.nix
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -9,16 +9,16 @@
 buildNpmPackage rec {
   pname = "playwright-mcp";
   # nixpkgs-update: no auto update
-  version = "0.0.84";
+  version = "0.0.87";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright-mcp";
     tag = "v${version}";
-    hash = "sha256-ijUhAxZls2QQkwNUtO7Ip51h+/I4OBqj5V7WCm8cU84=";
+    hash = "sha256-kYh099EgKnF9q+utAeKRwjdH4brJLiRWy3sn54ccODU=";
   };
 
-  npmDepsHash = "sha256-Z0Ab9kB1tow5//Y3FpQ6JxzITyqtP2BksPVp0mIoX1c=";
+  npmDepsHash = "sha256-BT7SSz54Vh6gVIdQPjGSPf7VPQK943Vey6zRfp14nhM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
