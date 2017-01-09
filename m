From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@klandest.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: rev update for 4.5.97
Date: Mon, 09 Jan 2017 23:08:08 +0000
Message-ID: <21772.patch.9112410f650a@nixpkgs.nixlore.dev>
In-Reply-To: <21772@nixpkgs.nixlore.dev>
References: <21772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21772/commits/9112410f650a37caeeb8ad666db0c8db18c3cb67
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@klandest.in>
---
 pkgs/applications/misc/subsurface/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index a1b03f48b220..a18a06f1b873 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   name = "subsurface-${version}";
 
   src = fetchgit {
-    sha256 = "0mbf8m5sbimbyvlh65sjlydrycr4ssfyfzdlqyl0wcpzw7h0qfp8";
+    sha256 = "035ywhicadmr9sh7zhfxsvpchwa9sywccacbspfam39n2hpyqnmm";
     url = "git://git.subsurface-divelog.org/subsurface";
-    rev = "5f15ad5a86ada3c5e574041a5f9d85235322dabb";
+    rev = "72bcb6481f3b935444d7868a74599dda133f9b43";
     branchName = "master";
   };
 
