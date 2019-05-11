From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: 1.7.3 -> 1.8.1
Date: Sat, 11 May 2019 13:48:20 +0000
Message-ID: <61293.patch.f0b267331214@nixpkgs.nixlore.dev>
In-Reply-To: <61293@nixpkgs.nixlore.dev>
References: <61293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61293/commits/f0b267331214bbab602ff2b04339fb2d09c94cb9
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/buildah/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index 47db8c9fea63..002d90e3f1f8 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -3,13 +3,13 @@
 , go-md2man }:
 
 let
-  version = "1.7.3";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "containers";
     repo = "buildah";
-    sha256 = "154zjkccinf6nvbz5a8rdlkgy7fi6yz11wi100jn9cmsjydspax8";
+    sha256 = "1w8w10pw5mpr3lc78z2dx3vck40cl7s3zsizsxhs0a9kxnfp01j9";
   };
   goPackagePath = "github.com/containers/buildah";
 
