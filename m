From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lout: 3.43.5 -> 3.43.8
Date: Fri, 18 Dec 2026 13:03:37 +0000
Message-ID: <604204.patch.955219b56394@nixpkgs.nixlore.dev>
In-Reply-To: <604204@nixpkgs.nixlore.dev>
References: <604204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604204/commits/955219b563945f1b3c847558e1917a5f1fbd949e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lout/package.nix b/pkgs/by-name/lo/lout/package.nix
index 11ab8747f767..4e3c361378ef 100644
--- a/pkgs/by-name/lo/lout/package.nix
+++ b/pkgs/by-name/lo/lout/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lout";
-  version = "3.43.5";
+  version = "3.43.8";
 
   src = fetchFromGitHub {
     owner = "william8000";
     repo = "lout";
     rev = finalAttrs.version;
-    hash = "sha256-UAAIAQ2BPF51mQPakN4Tvydr5PibP1JerM04d0bg0QQ=";
+    hash = "sha256-YSVRX2j6vDCeiZ5I8XOUs8QOuxqqWerUDNf/F7odq4E=";
   };
 
   buildInputs = [ ghostscript ];
