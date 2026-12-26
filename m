From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libipt: 2.2.1 -> 2.2.2
Date: Sat, 26 Dec 2026 18:29:38 +0000
Message-ID: <607725.patch.87231a8dfd92@nixpkgs.nixlore.dev>
In-Reply-To: <607725@nixpkgs.nixlore.dev>
References: <607725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607725/commits/87231a8dfd92d46f03e5698a0779f7efac8d060d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/intel/libipt/releases/tag/v2.2.2

diff: https://github.com/intel/libipt/compare/v2.2.1...v2.2.2
---
 pkgs/by-name/li/libipt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libipt/package.nix b/pkgs/by-name/li/libipt/package.nix
index 6fa568cc9cb3..cebdff5820b8 100644
--- a/pkgs/by-name/li/libipt/package.nix
+++ b/pkgs/by-name/li/libipt/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libipt";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libipt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ym2ARpO64FvCMOmQRVlT1UETGNfqqJFIK4qv1rW3uDw=";
+    hash = "sha256-ISfaBdCCejZwBloFSylIvZTrqxAgBFrzyOp8mhfI22o=";
   };
 
   nativeBuildInputs = [ cmake ];
