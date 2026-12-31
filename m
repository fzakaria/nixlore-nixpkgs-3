From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcv: 0.4.1 -> 1.1.0
Date: Thu, 31 Dec 2026 13:42:37 +0000
Message-ID: <609836.patch.8b2ee0121b23@nixpkgs.nixlore.dev>
In-Reply-To: <609836@nixpkgs.nixlore.dev>
References: <609836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609836/commits/8b2ee0121b231f31e6f7b1088415c833f8ca3d77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86912cabb506fff1ca203b9a98046b497eacb9b7)
---
 pkgs/by-name/dc/dcv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
index 1d9c2db5ad2d..222715f137a0 100644
--- a/pkgs/by-name/dc/dcv/package.nix
+++ b/pkgs/by-name/dc/dcv/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcv";
-  version = "0.4.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "tokuhirom";
     repo = "dcv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-17tbN+eTjRCSp5qSpNasczjnJvgR7o7JxCMBzjXRxkY=";
+    hash = "sha256-d5m+/DgAP1uAq+iCe4swIMWFCV/YjsnwEjKHklfQIFw=";
   };
 
-  vendorHash = "sha256-15939rU4f0d+gdW+rZ2ren1S3EZxyB3YQf8iAJzEMI0=";
+  vendorHash = "sha256-ryQxLy3nOu3xXdBkyvR53kY6yeW1rHuG+aILyntf14c=";
 
   # Don't use the vendored dependencies as they are out of sync with go.mod
   # Instead, let Go download dependencies through the module proxy
