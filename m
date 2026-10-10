From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libumem: 4.1.0 -> 4.4.2
Date: Sat, 10 Oct 2026 02:59:44 +0000
Message-ID: <572332.patch.56e6d1c6797f@nixpkgs.nixlore.dev>
In-Reply-To: <572332@nixpkgs.nixlore.dev>
References: <572332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572332/commits/56e6d1c6797f62c80777c5bb7d92253745521f95
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (claude-opus-5-5)
---
 pkgs/by-name/li/libumem/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libumem/package.nix b/pkgs/by-name/li/libumem/package.nix
index 1765ef375f43..38b85c611c56 100644
--- a/pkgs/by-name/li/libumem/package.nix
+++ b/pkgs/by-name/li/libumem/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libumem";
-  version = "4.1.0";
+  version = "4.4.2";
 
   src = fetchzip {
     url = "https://codeberg.org/gregburd/libumem/archive/v${finalAttrs.version}.tar.gz";
-    hash = "sha256-KJMbA7HNuXhvtgmaMuZSXLf8wqarWHrlUlsSb+FzOLw=";
+    hash = "sha256-JQljTUDo0lhcFS/VqfbfJPFwyJy+U6lYfP5NYoq6Gik=";
   };
 
   outputs = [
