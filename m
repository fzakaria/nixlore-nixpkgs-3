From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bend2: 2.0.37 -> 2.0.41
Date: Mon, 26 Oct 2026 15:22:12 +0000
Message-ID: <579271.patch.b1bbc88d73d4@nixpkgs.nixlore.dev>
In-Reply-To: <579271@nixpkgs.nixlore.dev>
References: <579271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579271/commits/b1bbc88d73d4e295448ea14d4bffa67bbddeb979
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bend2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bend2/package.nix b/pkgs/by-name/be/bend2/package.nix
index 4e943dca35aa..ef2ddc624340 100644
--- a/pkgs/by-name/be/bend2/package.nix
+++ b/pkgs/by-name/be/bend2/package.nix
@@ -29,13 +29,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bend2";
-  version = "2.0.37";
+  version = "2.0.41";
 
   src = fetchFromGitHub {
     owner = "bendlang";
     repo = "bend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BtOznD2a757sWIqHU57fRJdjEGDOcYnwHO3dp9YxBIY=";
+    hash = "sha256-ZFGTX6JuE9t1wfaVKigfjjGJbIK28KmPza4SKNWH7og=";
   };
 
   __structuredAttrs = true;
