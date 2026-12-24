From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vdrPlugins.epgsearch: 2.4.6 -> 2.4.7
Date: Thu, 24 Dec 2026 12:12:06 +0000
Message-ID: <606885.patch.da3b92912ccf@nixpkgs.nixlore.dev>
In-Reply-To: <606885@nixpkgs.nixlore.dev>
References: <606885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606885/commits/da3b92912ccf0c8b3855dff943185958bf589f05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
(cherry picked from commit 1d43c8d49121b22f90ea84ba754f8d50e7944d09)
---
 pkgs/by-name/vd/vdr/epgsearch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/epgsearch/default.nix b/pkgs/by-name/vd/vdr/epgsearch/default.nix
index 33f029bdba3d..b05ed93cc755 100644
--- a/pkgs/by-name/vd/vdr/epgsearch/default.nix
+++ b/pkgs/by-name/vd/vdr/epgsearch/default.nix
@@ -10,12 +10,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-epgsearch";
-  version = "2.4.6";
+  version = "2.4.7";
 
   src = fetchFromGitHub {
     repo = "vdr-plugin-epgsearch";
     owner = "vdr-projects";
-    sha256 = "sha256-+csxlLBSIKiYIjgEPj0IUP8wZX9zuOM26cgA99uZ3EA=";
+    sha256 = "sha256-E7XcF5UjkSiCbsJqNkkewZFtY5j2mT6xGuYb3BFz8bM=";
     rev = "v${version}";
   };
 
