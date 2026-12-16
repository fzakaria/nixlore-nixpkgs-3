From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irccat: 0.4.13 -> 0.4.14
Date: Wed, 16 Dec 2026 20:20:44 +0000
Message-ID: <603392.patch.dfa611136875@nixpkgs.nixlore.dev>
In-Reply-To: <603392@nixpkgs.nixlore.dev>
References: <603392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603392/commits/dfa61113687542970fd3941b77218dd614918f09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irccat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irccat/package.nix b/pkgs/by-name/ir/irccat/package.nix
index 8790c3da87ca..e08068879500 100644
--- a/pkgs/by-name/ir/irccat/package.nix
+++ b/pkgs/by-name/ir/irccat/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "irccat";
-  version = "0.4.13";
+  version = "0.4.14";
 
   src = fetchFromGitHub {
     owner = "irccloud";
     repo = "irccat";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mc5ccJnnDKTZr4GHI6YUOEr8Rwtkw1rrpL4gwOlLyb0=";
+    hash = "sha256-osTGztNTzt8UhdMOiY1KYDCdwnNhRwCkZ/QTT6cMnzQ=";
   };
 
-  vendorHash = "sha256-SUE868jVJywqE0A5yjMWohrMw58OUnxGGxvcR8UzPfE=";
+  vendorHash = "sha256-kJpw3OnIZUmEK3Nwo1zhdFaZwkYhWPtXiaqCR094bMQ=";
 
   meta = {
     homepage = "https://github.com/irccloud/irccat";
