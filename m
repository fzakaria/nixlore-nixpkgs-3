From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.100.1 -> 3.100.2
Date: Thu, 17 Dec 2026 19:01:54 +0000
Message-ID: <603888.patch.284f7305c8c1@nixpkgs.nixlore.dev>
In-Reply-To: <603888@nixpkgs.nixlore.dev>
References: <603888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603888/commits/284f7305c8c1ac0b7fbfc823016683fcd733c1bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trufflehog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index 17bec705c9c5..b0240d43b28e 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.100.1";
+  version = "3.100.2";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z3J8QaCXWD4nGejm6BRpAJCtVK0H9n3MGro0VqTnfTA=";
+    hash = "sha256-UHp/q0uJUfS/tgRfDnxwxS/m7t668xo/lQXNEIL2Cp4=";
   };
 
-  vendorHash = "sha256-B4ocfZFvRQIy3+Ve301HIbUFPSxdzvp+t/lSALc6gUU=";
+  vendorHash = "sha256-fEMCMOLELs7isOv9BA93rvC/xLRSb6KNez+IRPPHinU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
