From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avdl: 0.1.10+1.12.1 -> 0.1.11+1.12.2
Date: Tue, 29 Dec 2026 22:53:31 +0000
Message-ID: <609186.patch.1ceddf62763f@nixpkgs.nixlore.dev>
In-Reply-To: <609186@nixpkgs.nixlore.dev>
References: <609186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609186/commits/1ceddf62763fc3d3c80e76bdacd63c96cfaad9ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avdl/package.nix b/pkgs/by-name/av/avdl/package.nix
index a9ef6507d626..a09268269673 100644
--- a/pkgs/by-name/av/avdl/package.nix
+++ b/pkgs/by-name/av/avdl/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "avdl";
-  version = "0.1.10+1.12.1";
+  version = "0.1.11+1.12.2";
 
   src = fetchFromGitHub {
     owner = "jonhoo";
     repo = "avdl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DGRBLXE8YMZs1fBBuTtUuhsc490IJB3G9Khddk3l8gw=";
+    hash = "sha256-Jq9GVQraEJkYa4sG7g84oSd7Uo9+lq3oLml0s3pzB1s=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-wTiQ1Ssn6Q1ZjR52a4+qyDrQqVUcP+/4paOjKKPJuII=";
+  cargoHash = "sha256-06lI/0asLD2cHSLJ7Ch87nTjGAOPAKKel2AO6M0nD5w=";
 
   meta = {
     description = "Rust port of avro-tools' IDL tooling";
