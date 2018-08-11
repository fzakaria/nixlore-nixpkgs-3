From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] minor version bump, still not working
Date: Sat, 11 Aug 2018 05:04:40 +0000
Message-ID: <44887.patch.27e6073f3d7c@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/27e6073f3d7c30e1b4a0063bc9bfa2feb74a9d16
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
index dcbec20f2fee..67464070df90 100644
--- a/pkgs/development/tools/ats-pkg/default.nix
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -7,7 +7,7 @@
 , zip-archive, zlib
 }:
 let
-  ats-pkg-version = "3.2.1.9";
+  ats-pkg-version = "3.2.1.12";
 in
 stdenv.mkDerivation rec {
   name = "ats-pkg";
