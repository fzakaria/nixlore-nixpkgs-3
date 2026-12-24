From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prevail: 0.2.6 -> 0.3.0
Date: Thu, 24 Dec 2026 19:31:09 +0000
Message-ID: <607003.patch.4a5410fa5ff5@nixpkgs.nixlore.dev>
In-Reply-To: <607003@nixpkgs.nixlore.dev>
References: <607003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607003/commits/4a5410fa5ff5e0ba7c55a899cf26ec3c62dd61e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224193109.0eDvijtFsAKcC0YcqvfPNySJzz0uktL23mhWWaQ1wmM@z>

---
 pkgs/by-name/pr/prevail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prevail/package.nix b/pkgs/by-name/pr/prevail/package.nix
index 90008db78ad1..c8b9d1889378 100644
--- a/pkgs/by-name/pr/prevail/package.nix
+++ b/pkgs/by-name/pr/prevail/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prevail";
-  version = "0.2.6";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "vbpf";
     repo = "prevail";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-c4km7WO9K0Hb0mTOkilXLwpFC8pJ8MEIqqlpBLJoC10=";
+    hash = "sha256-ggmQ+P7Fo/lCf8oHb0WQQK8HKeNJUS9Udhf5ea1h6Dg=";
   };
 
   patches = [
