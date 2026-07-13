From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpl: 2.16.0 -> 2.18.0
Date: Mon, 13 Jul 2026 10:49:18 +0000
Message-ID: <541385.patch.dd12e1fa38cf@nixpkgs.nixlore.dev>
In-Reply-To: <541385@nixpkgs.nixlore.dev>
References: <541385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541385/commits/dd12e1fa38cf61b9e13d09fc2129c562fd1ee1f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index 6043bfabde61..6079ef960ba3 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvpl";
-  version = "2.16.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libvpl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TbneMexrGShBE83WRCHvECucG2/eYMtljwb3yvCTP7k=";
+    hash = "sha256-0e8kwiq+Sc9RZBJ+D1eVm7X9v8k46EuCiyjPvEa2dfQ=";
   };
 
   strictDeps = true;
