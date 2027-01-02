From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] godevccu: 0.15.0 -> 0.17.0
Date: Sat, 02 Jan 2027 05:23:58 +0000
Message-ID: <610441.patch.241d99a4d6fa@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/241d99a4d6fa368e6109b53f2cc42d53e0742901
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/godevccu/compare/v0.15.0...v0.17.0

Changelog: https://github.com/SukramJ/godevccu/blob/v0.17.0/CHANGELOG.md
---
 pkgs/by-name/go/godevccu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index ab869ca352e5..9fef4f034796 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "godevccu";
-  version = "0.15.0";
+  version = "0.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TlQ35eH+7lYmurHv/p1XlRMNkpOaDaIXX6/4M2lMVO8=";
+    hash = "sha256-1DVvGyKvpdVI2zI4vuwCZFWJ6sL2qwITiR/8rGhqrC0=";
   };
 
-  vendorHash = "sha256-xX+cl3EwBvAsJuZLR1Pv+gH2AsoICkKvKM9tco/QamA=";
+  vendorHash = "sha256-SNl9gB/x++LS4qChvmwz7+35x4n7IWXezMt3veNH1K8=";
 
   passthru.updateScript = nix-update-script { };
 
