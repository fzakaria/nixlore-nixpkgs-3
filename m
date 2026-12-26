From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samrewritten: 1.6.8 -> 1.6.9
Date: Sat, 26 Dec 2026 06:14:05 +0000
Message-ID: <607532.patch.b950cb468b4a@nixpkgs.nixlore.dev>
In-Reply-To: <607532@nixpkgs.nixlore.dev>
References: <607532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607532/commits/b950cb468b4a85d5828bece720a6f1e8d488961e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 5ddde76aa4ee..3dfe3552a06c 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samrewritten";
-  version = "1.6.8";
+  version = "1.6.9";
 
   src = fetchFromGitHub {
     owner = "PaulCombal";
     repo = "SamRewritten";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XL6HMGNmVj0izf+sulVQy7C5TxMGAcfpFnlGMuEFtao=";
+    hash = "sha256-jmGQebiyngo5BkhOuZh5jMgfFqFCQ8gv04gyMgCrDME=";
   };
 
-  cargoHash = "sha256-RQXfSv1oSMmUxntk6DxgAXwqj7cOqZ/T1QU4AGt6Rn8=";
+  cargoHash = "sha256-m9cz+KaR8ufrmSUVkkXzmFq1YENq+1dlYXrHzmPyIzI=";
 
   # Tests require network access and a running Steam client. Skipping.
   doCheck = false;
