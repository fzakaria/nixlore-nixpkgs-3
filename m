From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtorrent: 0.16.30 -> 0.16.31
Date: Mon, 21 Dec 2026 15:19:57 +0000
Message-ID: <605579.patch.88e038a4fec9@nixpkgs.nixlore.dev>
In-Reply-To: <605579@nixpkgs.nixlore.dev>
References: <605579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605579/commits/88e038a4fec9e70e7816e4cf278b08dc8bff7a18
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rakshasa/rtorrent/compare/v0.16.30...v0.16.31

Changelog: https://github.com/rakshasa/rtorrent/releases/tag/v0.16.31
---
 pkgs/by-name/rt/rtorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 23e4d65455d9..37f0477ff823 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtorrent";
-  version = "0.16.30";
+  version = "0.16.31";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "rtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XYBkBrbmwLg/t/SmuRigCz2dggMc/riU/2LPD10XA3M=";
+    hash = "sha256-G77Yz1rIHS79MUy8CTcvtPU6+3bP1+TkcG8sQSr08LM=";
   };
 
   outputs = [
