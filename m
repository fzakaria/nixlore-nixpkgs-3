From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbyak: 7.47 -> 7.48
Date: Mon, 21 Dec 2026 16:05:58 +0000
Message-ID: <605599.patch.2870e3961363@nixpkgs.nixlore.dev>
In-Reply-To: <605599@nixpkgs.nixlore.dev>
References: <605599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605599/commits/2870e3961363ca537eaaa172fac009561f810c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbyak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
index b7e8d1d354cf..3b93ba68b94d 100644
--- a/pkgs/by-name/xb/xbyak/package.nix
+++ b/pkgs/by-name/xb/xbyak/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbyak";
-  version = "7.47";
+  version = "7.48";
 
   src = fetchFromGitHub {
     owner = "herumi";
     repo = "xbyak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IJwuTdGo0hIrkVM1aZdFQdrjr+LdtOGQIc89wSfW3Q4=";
+    hash = "sha256-3yWXKGN1wNL/tbwuSdXKcFyLo3Am+dLKwYSOBSlS2Ew=";
   };
 
   nativeBuildInputs = [ cmake ];
