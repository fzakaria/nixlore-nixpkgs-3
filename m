From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.100.2 -> 3.101.0
Date: Wed, 30 Dec 2026 03:22:56 +0000
Message-ID: <609257.patch.2a26a0361b14@nixpkgs.nixlore.dev>
In-Reply-To: <609257@nixpkgs.nixlore.dev>
References: <609257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609257/commits/2a26a0361b1461612559e83801b05e9d115d7939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trufflehog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index b0240d43b28e..301edf394411 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.100.2";
+  version = "3.101.0";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UHp/q0uJUfS/tgRfDnxwxS/m7t668xo/lQXNEIL2Cp4=";
+    hash = "sha256-/enXsLUhdbbH4Na1PHyl6pqkXv7/jpjTW6B86VqupaQ=";
   };
 
-  vendorHash = "sha256-fEMCMOLELs7isOv9BA93rvC/xLRSb6KNez+IRPPHinU=";
+  vendorHash = "sha256-eLCg47twm1D/oWGBtCPf/ug4vqKFS2I2u71VdGy5mQE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
