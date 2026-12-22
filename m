From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.336 -> 1.5.337
Date: Tue, 22 Dec 2026 06:09:59 +0000
Message-ID: <605867.patch.6d292ac815d1@nixpkgs.nixlore.dev>
In-Reply-To: <605867@nixpkgs.nixlore.dev>
References: <605867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605867/commits/6d292ac815d1be7ae5627359b0adf8f03cb6ae1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index 79d1dfa8fcb3..d03a8af503d9 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.336";
+  version = "1.5.337";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-qcNrLn9+nGjQYxCNRYlO4X/5Kkfyadl6vXNhNn5ANrw=";
+    hash = "sha256-kXhtp5DvpsaCNP1Tt155sJQacwskfUTHqFqXP99zQuI=";
   };
 
   strictDeps = true;
