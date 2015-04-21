From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] rustRegistry: Update
Date: Tue, 21 Apr 2015 18:03:34 +0000
Message-ID: <7501.patch.a5c0a06ee59f@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501/commits/a5c0a06ee59f6a51594c9138a5f467f69b465b9c
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 2f2465a2b179..8cbc4a73d28f 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,13 +7,13 @@
 { runCommand, fetchgit, git }:
 
 let
-  version = "2015-04-20";
+  version = "2015-04-23";
 
   src = fetchgit {
       url = git://github.com/rust-lang/crates.io-index.git;
 
-      rev = "c7112fed5f973e438bb600946016c5083e66b1c9";
-      sha256 = "0vyrz7d6zvh79hx5fg557g93r9qm40wx1g4hx7304lina4smk30h";
+      rev = "965b634156cc5c6f10c7a458392bfd6f27436e7e";
+      sha256 = "1hbl3g1d6yz6x2fm76dxmcn8rdrmri4l9n6flvv0pkn4hsid7zw1";
 
       # cargo needs the 'master' branch to exist
       leaveDotGit = true;
