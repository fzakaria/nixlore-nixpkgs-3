From: "Ben Knight" <benknight135@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] playwright-mcp: 0.0.83 -> 0.0.84
Date: Sat, 28 Nov 2026 12:04:21 +0000
Message-ID: <594554.patch.55d4bd3a3ee3@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/55d4bd3a3ee39f1657b0f58c6937735c70a11885
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128120421.oORwoIk28XhG3Z2-A2yzwCf5W0b1xqsZrwD1d6NGCAg@z>

---
 pkgs/by-name/pl/playwright-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
index 10fbdd72fc50..cdee557b586f 100644
--- a/pkgs/by-name/pl/playwright-mcp/package.nix
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -9,16 +9,16 @@
 buildNpmPackage rec {
   pname = "playwright-mcp";
   # nixpkgs-update: no auto update
-  version = "0.0.83";
+  version = "0.0.84";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright-mcp";
     tag = "v${version}";
-    hash = "sha256-Pkm4kmnWgLX7wmPjL3hM3LWfkPwIVUoW3Wp/RHjX/hA=";
+    hash = "sha256-ijUhAxZls2QQkwNUtO7Ip51h+/I4OBqj5V7WCm8cU84=";
   };
 
-  npmDepsHash = "sha256-+uDq8oXkxQK4SNXBNZFtd4zrun1MGeSMeiLHViaNqHY=";
+  npmDepsHash = "sha256-Z0Ab9kB1tow5//Y3FpQ6JxzITyqtP2BksPVp0mIoX1c=";
 
   nativeBuildInputs = [ makeWrapper ];
 
