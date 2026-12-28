From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.7.4 -> 2.8.2
Date: Mon, 28 Dec 2026 21:09:54 +0000
Message-ID: <608666.patch.8791aba5e439@nixpkgs.nixlore.dev>
In-Reply-To: <608666@nixpkgs.nixlore.dev>
References: <608666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608666/commits/8791aba5e439576fb60224f33955a90879e86663
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 102efa107e44..0a1842310cf9 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.7.4";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h43tsdw/ceF8jyxcEcunA2X0rX8cZgl8m0BBhebJ+dI=";
+    hash = "sha256-0IOlmNOLQfvJh5wd02RncNY9wHU3VL9yxj5CSNe8Pp4=";
   };
 
-  cargoHash = "sha256-3FWnefWJtV1LRyuAFlFg7tIlp3Ntv8VGfi6zYQ9Y4do=";
+  cargoHash = "sha256-BgPqkYI+2SOD40dqRW0yG4Xdgel2675ZT8op8d5Fhyg=";
 
   buildInputs = [
     zstd
