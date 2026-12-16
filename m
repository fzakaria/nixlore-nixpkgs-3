From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.7.3 -> 2.7.4
Date: Wed, 16 Dec 2026 19:21:14 +0000
Message-ID: <603368.patch.633b50da8abd@nixpkgs.nixlore.dev>
In-Reply-To: <603368@nixpkgs.nixlore.dev>
References: <603368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603368/commits/633b50da8abd2f0c1d757f80ec4cc05e437e3bf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 6e520628d0b5..102efa107e44 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.7.3";
+  version = "2.7.4";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L1XCh+JZlfXHpitbmLb2pVsKcIbBv0aj+7+l1WR6SA8=";
+    hash = "sha256-h43tsdw/ceF8jyxcEcunA2X0rX8cZgl8m0BBhebJ+dI=";
   };
 
-  cargoHash = "sha256-OmMzKBdmXdvRcU4PPsiyFL8dAYnxODZ+SIYWyaUV9Uc=";
+  cargoHash = "sha256-3FWnefWJtV1LRyuAFlFg7tIlp3Ntv8VGfi6zYQ9Y4do=";
 
   buildInputs = [
     zstd
