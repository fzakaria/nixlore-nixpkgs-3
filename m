From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: 3.1.1 -> 3.1.2
Date: Wed, 16 Dec 2026 20:27:06 +0000
Message-ID: <603396.patch.3fe86b2e9da1@nixpkgs.nixlore.dev>
In-Reply-To: <603396@nixpkgs.nixlore.dev>
References: <603396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603396/commits/3fe86b2e9da117bc6d17cf8b43e5d0f027d9d64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index 75916efbd3ec..f5c4fe4e9a98 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -7,14 +7,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tempo";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tempo";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-p6EtNjQHM0U+fkyIL4OC5ZYrn5Md9SvQV9gPQWq4+ik=";
+    hash = "sha256-5GoV4d8pIVm2EVDJ74vGPWhL4QCFLXwFpiXbQ1Osb/c=";
   };
 
   vendorHash = null;
