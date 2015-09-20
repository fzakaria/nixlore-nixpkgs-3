From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handbrake: 0.9.9 -> 0.10.2
Date: Sun, 20 Sep 2015 17:16:12 +0000
Message-ID: <9964.patch.019c88654017@nixpkgs.nixlore.dev>
In-Reply-To: <9964@nixpkgs.nixlore.dev>
References: <9964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9964/commits/019c88654017efad6904f0c14bfad5b8b23cfe71
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog is quite extensive, for more information please find the
changes documented here:
https://github.com/HandBrake/HandBrake/blob/master/NEWS

Built and run successfully on local.
---
 pkgs/applications/video/handbrake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index be10cc7744a5..b93030fe9230 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -28,7 +28,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.9.9";
+  version = "0.10.2";
   name = "handbrake-${version}";
 
   # ToDo: doesn't work (yet)
