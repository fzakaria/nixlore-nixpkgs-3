From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate: 1.9.0 -> 1.10.0
Date: Mon, 14 Dec 2026 09:09:31 +0000
Message-ID: <602244.patch.6fff325e55a1@nixpkgs.nixlore.dev>
In-Reply-To: <602244@nixpkgs.nixlore.dev>
References: <602244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602244/commits/6fff325e55a1ff133b5ef01be9d27a23cc490626
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkmate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkmate/package.nix b/pkgs/by-name/ch/checkmate/package.nix
index 13ac13cd83d5..f15527a31ff9 100644
--- a/pkgs/by-name/ch/checkmate/package.nix
+++ b/pkgs/by-name/ch/checkmate/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "checkmate";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "adedayo";
     repo = "checkmate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0nDV3sdotft/3HdeBFgY/7T2mIxEdAF6ZKA4mKu9N7A=";
+    hash = "sha256-F80cxe7aAc2d6FnaKJQJrmW0ulrtpZT+4u12fBcX+7s=";
   };
 
   vendorHash = "sha256-bXybxXl0qxHGLNTWaGWkLH6l8yrt9a37NMQO5cC2tyc=";
