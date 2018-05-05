From: "Richard DW Redcroft" <Richard@mythreed.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update runtime.nix
Date: Sat, 05 May 2018 00:47:16 +0000
Message-ID: <39993.patch.5dece02a57d5@nixpkgs.nixlore.dev>
In-Reply-To: <39993@nixpkgs.nixlore.dev>
References: <39993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39993/commits/5dece02a57d5ee81f3aae69ff9abc0065a4d9134
X-GitHub-Login: Redcroft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot to update sha256
---
 pkgs/applications/misc/houdini/runtime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index 4b76956d202d..7477e5c0af2a 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   name = "houdini-runtime-${version}";
   src = requireFile rec {
     name = "houdini-${version}-linux_x86_64_gcc4.8.tar.gz";
-    sha256 = "14i0kzv881jqd5z9jshri1fxxi3pkxdmi5l4p2b51c9i3apsxmw6";
+    sha256 = "7e483072a0e6e751a93f2a2f968cccb2d95559c61106ffeb344c95975704321b";
     message = ''
       This nix expression requires that ${name} is already part of the store.
       Download it from https://sidefx.com and add it to the nix store with:
