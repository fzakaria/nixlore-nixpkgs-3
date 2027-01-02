From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clp: 1.17.11 -> 1.17.12
Date: Sat, 02 Jan 2027 03:09:46 +0000
Message-ID: <610406.patch.e4ac9e5ef449@nixpkgs.nixlore.dev>
In-Reply-To: <610406@nixpkgs.nixlore.dev>
References: <610406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610406/commits/e4ac9e5ef44969ebeadb9b773b1240bc14882c06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clp/package.nix b/pkgs/by-name/cl/clp/package.nix
index 99f3ee2c59de..fce166d1539e 100644
--- a/pkgs/by-name/cl/clp/package.nix
+++ b/pkgs/by-name/cl/clp/package.nix
@@ -9,13 +9,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.17.11";
+  version = "1.17.12";
   pname = "clp";
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Clp";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-Gt42F6xc1XgcB6VvtaSAam8/QLJjPRHNKkx3sBFwcFg=";
+    hash = "sha256-81klcMCTM4CV4ck1jAsBW/n7Z7CPhcr/Ge8jAwjKPSM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
