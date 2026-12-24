From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vdrPlugins.markad: 4.3.2 -> 4.3.3
Date: Thu, 24 Dec 2026 12:12:07 +0000
Message-ID: <606885.patch.8b8633900a65@nixpkgs.nixlore.dev>
In-Reply-To: <606885@nixpkgs.nixlore.dev>
References: <606885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606885/commits/8b8633900a6580603744244dac8b688612834de3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
(cherry picked from commit cddee44a275cfdb8215151e62abe1ae41733cf03)
---
 pkgs/by-name/vd/vdr/markad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/markad/default.nix b/pkgs/by-name/vd/vdr/markad/default.nix
index 8c654078546b..42b08684147a 100644
--- a/pkgs/by-name/vd/vdr/markad/default.nix
+++ b/pkgs/by-name/vd/vdr/markad/default.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-markad";
-  version = "4.3.2";
+  version = "4.3.3";
 
   src = fetchFromGitHub {
     repo = "vdr-plugin-markad";
     owner = "kfb77";
-    hash = "sha256-mqKgOLjkJAWSMCrnvlJBPECozPwqWyG04BPWWWewsSM=";
+    hash = "sha256-DLh0YjKfW22LYLOI5M6HZ2nlMg9twsDNlrWcZyAbV+I=";
     tag = "V${version}";
   };
 
