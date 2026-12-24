From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papilo: 3.0.2 -> 3.0.3
Date: Thu, 24 Dec 2026 19:41:50 +0000
Message-ID: <607007.patch.de5f4271107d@nixpkgs.nixlore.dev>
In-Reply-To: <607007@nixpkgs.nixlore.dev>
References: <607007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607007/commits/de5f4271107d2d40bfd60f2c11e75d218576581b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
index a3165944a7c1..9f9cce69041f 100644
--- a/pkgs/by-name/pa/papilo/package.nix
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papilo";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "papilo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EnFfFJ2PIWB0Xw8k6HZ1MU4KQRxgvC4kFM2Y/38/4PE=";
+    hash = "sha256-9VFXjYxYGbjtNaoIXFw5WhpUnDe2XVFMHpkw5H69CI8=";
   };
 
   # skip SEGFAULT tests
