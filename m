From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsnet: 1.0.0 -> 1.1.0
Date: Wed, 30 Dec 2026 15:34:59 +0000
Message-ID: <609478.patch.6b21a31de19f@nixpkgs.nixlore.dev>
In-Reply-To: <609478@nixpkgs.nixlore.dev>
References: <609478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609478/commits/6b21a31de19f0916210e1a397f0ba01f720ea2b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
index 9cd008a895c2..b4c93bb710a2 100644
--- a/pkgs/by-name/ds/dsnet/package.nix
+++ b/pkgs/by-name/ds/dsnet/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dsnet";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "naggie";
     repo = "dsnet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oiJ0JAbGkhAQq25lqqz2YyQLrEwPZ6sy7KTa5q3m+/0=";
+    hash = "sha256-LDd+nJjOCagcxTQ0pyyF/pa4Do3k+72BKkdKLaOwAy8=";
   };
   vendorHash = "sha256-Q2Ipj9yZ+/GUBEmDvgwFLLww7EXnbvdvj/shGQnh1G8=";
 
