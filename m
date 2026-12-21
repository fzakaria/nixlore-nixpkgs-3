From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorrent-rakshasa: 0.16.30 -> 0.16.31
Date: Mon, 21 Dec 2026 15:19:56 +0000
Message-ID: <605579.patch.5c92fe3ced58@nixpkgs.nixlore.dev>
In-Reply-To: <605579@nixpkgs.nixlore.dev>
References: <605579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605579/commits/5c92fe3ced58a4e6bcf51bd211d0405226fe5719
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rakshasa/libtorrent/compare/v0.16.30...v0.16.31
---
 pkgs/by-name/li/libtorrent-rakshasa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index c278ec198a79..b2e4a8764d1e 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rakshasa";
-  version = "0.16.30";
+  version = "0.16.31";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K+4w7Q7JTWtgd2npyKSsmukRA47m7fGOpJLOY0l0T8Q=";
+    hash = "sha256-bA9rEZLMivrSUCYZ9xgqPscTglOVjnU+1rJOIG5CD+8=";
   };
 
   strictDeps = true;
