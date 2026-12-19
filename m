From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcv: 0.4.0 -> 0.4.1
Date: Sat, 19 Dec 2026 10:19:24 +0000
Message-ID: <604596.patch.cb4d70b847fa@nixpkgs.nixlore.dev>
In-Reply-To: <604596@nixpkgs.nixlore.dev>
References: <604596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604596/commits/cb4d70b847faee5edd08fe5b60bd3cee234c2b2a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 995c8698b5dd8a42c9a7cce8fb10337029d99a5d)
---
 pkgs/by-name/dc/dcv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
index b229e8666abe..1d9c2db5ad2d 100644
--- a/pkgs/by-name/dc/dcv/package.nix
+++ b/pkgs/by-name/dc/dcv/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcv";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "tokuhirom";
     repo = "dcv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IQXhkTt0cFwg6dqTWEHNDHfDnOkI299CQgZWL63pRjU=";
+    hash = "sha256-17tbN+eTjRCSp5qSpNasczjnJvgR7o7JxCMBzjXRxkY=";
   };
 
-  vendorHash = "sha256-//pHi77wZjR3irLZTvyDVTPKe29pH/NiyEuBMkRj4nA=";
+  vendorHash = "sha256-15939rU4f0d+gdW+rZ2ren1S3EZxyB3YQf8iAJzEMI0=";
 
   # Don't use the vendored dependencies as they are out of sync with go.mod
   # Instead, let Go download dependencies through the module proxy
