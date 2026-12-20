From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvwm3: 1.1.5 -> 1.1.6
Date: Sun, 20 Dec 2026 18:34:49 +0000
Message-ID: <605157.patch.5bfd5936e86f@nixpkgs.nixlore.dev>
In-Reply-To: <605157@nixpkgs.nixlore.dev>
References: <605157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605157/commits/5bfd5936e86f60e3b2f386370ee84a53d724ac71
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvwm3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 8f0d0205d050..06149c93e695 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fvwm3";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "fvwmorg";
     repo = "fvwm3";
     rev = finalAttrs.version;
-    hash = "sha256-ODvQiIunMqzPe4fbA6bCtp2+E7L8Eo4m1peX99ZcglQ=";
+    hash = "sha256-JKvNyhWj07jqwt70yWwAlp4PJhrrtdt8HNCxc3KYOio=";
   };
 
   nativeBuildInputs = [
