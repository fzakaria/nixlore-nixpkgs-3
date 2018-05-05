From: "Richard DW Redcroft" <Richard@mythreed.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update version 16.5.439
Date: Sat, 05 May 2018 00:47:15 +0000
Message-ID: <39993.patch.2a8d565914ca@nixpkgs.nixlore.dev>
In-Reply-To: <39993@nixpkgs.nixlore.dev>
References: <39993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39993/commits/2a8d565914ca5a0d3c89de19773b1332a6f5ca87
X-GitHub-Login: Redcroft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version to 16.5.439 (current prod build)
---
 pkgs/applications/misc/houdini/runtime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index 097386547f57..4b76956d202d 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -29,7 +29,7 @@ let
   license_dir = "~/.config/houdini";
 in
 stdenv.mkDerivation rec {
-  version = "16.5.405";
+  version = "16.5.439";
   name = "houdini-runtime-${version}";
   src = requireFile rec {
     name = "houdini-${version}-linux_x86_64_gcc4.8.tar.gz";
