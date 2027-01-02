From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forkstat: 0.04.00 -> 0.04.01
Date: Sat, 02 Jan 2027 00:55:05 +0000
Message-ID: <610382.patch.35682a5d35ea@nixpkgs.nixlore.dev>
In-Reply-To: <610382@nixpkgs.nixlore.dev>
References: <610382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610382/commits/35682a5d35ea80d316c682b3646a4f0aa4fa2285
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forkstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forkstat/package.nix b/pkgs/by-name/fo/forkstat/package.nix
index 0c04fbd21f31..3fc99f4c69b7 100644
--- a/pkgs/by-name/fo/forkstat/package.nix
+++ b/pkgs/by-name/fo/forkstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "forkstat";
-  version = "0.04.00";
+  version = "0.04.01";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "forkstat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-HHyGjhu8yaBvDncloW8ST2L4iUU2ik2ydW1z9pFhfrw=";
+    hash = "sha256-uFgMUfSojANxG7CmTRvXq/V6MlYSEBDjbs0EJVTAa9w=";
   };
 
   installFlags = [
