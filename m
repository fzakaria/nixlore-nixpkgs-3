From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttt: 1.14.0 -> 2.0.0
Date: Wed, 16 Dec 2026 15:40:27 +0000
Message-ID: <603239.patch.fb8e7e457bcb@nixpkgs.nixlore.dev>
In-Reply-To: <603239@nixpkgs.nixlore.dev>
References: <603239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603239/commits/fb8e7e457bcbe558608a0e71ff94e4a85612139b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
index d33dabdb95ea..b0b9ed404cc5 100644
--- a/pkgs/by-name/tt/ttt/package.nix
+++ b/pkgs/by-name/tt/ttt/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "ttt";
-  version = "1.14.0";
+  version = "2.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "eugenioenko";
     repo = "ttt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uMK7OuJRV+Ebxha689ik+aROyF6CHZ9H5VBFCAunQpU=";
+    hash = "sha256-PWYV9b3/VR9gMjFAUFfmwsyRMhHKDjJ6i3/vXaDN1rM=";
   };
 
-  vendorHash = "sha256-orFRORMZ46xHomy0R/98/ENAFNc6J8WbAVo4tFmD5Vo=";
+  vendorHash = "sha256-dpkWm/QN6pejOCEljLqcYWV1MoDK3IOZGTy7ycxrffY=";
 
   ldflags = [
     "-s"
