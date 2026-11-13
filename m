From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saldo: 0.8.4 -> 0.9.3
Date: Fri, 13 Nov 2026 10:14:41 +0000
Message-ID: <587597.patch.7a15d78d87c0@nixpkgs.nixlore.dev>
In-Reply-To: <587597@nixpkgs.nixlore.dev>
References: <587597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587597/commits/7a15d78d87c0d65d95d381e17ca0671b430f1827
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saldo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
index ecee983a9bf4..b20acb50148b 100644
--- a/pkgs/by-name/sa/saldo/package.nix
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -20,14 +20,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "saldo";
-  version = "0.8.4";
+  version = "0.9.3";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "saldo";
     tag = finalAttrs.version;
-    hash = "sha256-QOhHDbXq+QHq6XV/ejt5+Si1bXRZZxLjsRlWVw7Zsuk=";
+    hash = "sha256-vVl1PU2suK3+wnKz8TOnVr6yqSSgc4W5Uyhj/ayZuxQ=";
   };
 
   postPatch = ''
