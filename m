From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] dav1d: 1.5.3 -> 1.6.0
Date: Thu, 31 Dec 2026 11:25:01 +0000
Message-ID: <609787.patch.86387ef90e1a@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/86387ef90e1a13ebfe50ff13a2c16ff5699293f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112501.KqFcu8oBHNrSJgR1IQCI-BUg0iiUrTkyN4dkr4aHTJQ@z>

---
 pkgs/by-name/da/dav1d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index 89b76c4d94bf..0da0abc29646 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -28,13 +28,13 @@ assert useVulkan -> withExamples;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dav1d";
-  version = "1.5.3";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "videolan";
     repo = "dav1d";
     tag = finalAttrs.version;
-    hash = "sha256-E3da/LJ8HNy1osExmupovqnL8JHgVNzPUCG5F8TJKXQ=";
+    hash = "sha256-1mMzgzSpx3U5POskhZSEJTUSkQROqLB0SLW0Zwkxt2Q=";
   };
 
   outputs = [
