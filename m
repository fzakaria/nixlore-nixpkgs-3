From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-gopass: 1.18.0 -> 1.18.2
Date: Tue, 29 Dec 2026 21:03:27 +0000
Message-ID: <609115.patch.10e46827fa42@nixpkgs.nixlore.dev>
In-Reply-To: <609115@nixpkgs.nixlore.dev>
References: <609115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609115/commits/10e46827fa422b7f752ef3d47836649326d138a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
index 6a8e197ac5db..5e544d29aaa7 100644
--- a/pkgs/by-name/gi/git-credential-gopass/package.nix
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-gopass";
-  version = "1.18.0";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "git-credential-gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jEAt3EkScvcVus3kZaRsm7mMILKrRx1oh44emTx8mLw=";
+    hash = "sha256-VjvSHtGswt+pia9FSNHXZjNH4I/qtM6mgtNHLWW/q9Y=";
   };
 
-  vendorHash = "sha256-X6s7dzVUoC4oei/11ppRrhu6w5qGvR4eNQvOXNKQQmw=";
+  vendorHash = "sha256-6TU8jZOMaeGu8fDbGNMV4TT06bGEFkqK85ELe6n5WDE=";
 
   subPackages = [ "." ];
 
