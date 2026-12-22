From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict-ng: 26.11.2 -> 26.11.3
Date: Tue, 22 Dec 2026 07:35:10 +0000
Message-ID: <605894.patch.d2174cd89550@nixpkgs.nixlore.dev>
In-Reply-To: <605894@nixpkgs.nixlore.dev>
References: <605894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605894/commits/d2174cd895503af7bca56bc79d0ae4a54b9c0f06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldendict-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goldendict-ng/package.nix b/pkgs/by-name/go/goldendict-ng/package.nix
index 0534841cf57f..eeb8308d1eee 100644
--- a/pkgs/by-name/go/goldendict-ng/package.nix
+++ b/pkgs/by-name/go/goldendict-ng/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goldendict-ng";
-  version = "26.11.2";
+  version = "26.11.3";
 
   src = fetchFromGitHub {
     owner = "xiaoyifang";
     repo = "goldendict-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OjEe07jRKCKcCa0Q52Fpaw7HG9GvcNTBD2ZQgeW/yPE=";
+    hash = "sha256-g/i8405qdJ3GISommnVJJ5hIfa22ezyTRCNQEYuBu18=";
   };
 
   strictDeps = true;
