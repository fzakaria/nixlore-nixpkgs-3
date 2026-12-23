From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unordered_dense: 5.4.0 -> 5.5.0
Date: Wed, 23 Dec 2026 15:33:15 +0000
Message-ID: <606516.patch.2395cd4d6a8a@nixpkgs.nixlore.dev>
In-Reply-To: <606516@nixpkgs.nixlore.dev>
References: <606516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606516/commits/2395cd4d6a8af7637c158320a04ea10cee2b9b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unordered_dense/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
index d30a3415a7c3..fe84139b9cc3 100644
--- a/pkgs/by-name/un/unordered_dense/package.nix
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unordered_dense";
-  version = "5.4.0";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "martinus";
     repo = "unordered_dense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5RIEFmwR0U87/zavnR6LpGn8aUGMBfrk1BIl0IGC9rk=";
+    hash = "sha256-+eA/r3DrcRfXoxHAY74Baa93hiYBe5h/BBG4ZzhEWs8=";
   };
 
   nativeBuildInputs = [ cmake ];
