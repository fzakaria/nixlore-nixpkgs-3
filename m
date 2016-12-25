From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/88] nixpart: Update to latest master version
Date: Sun, 25 Dec 2016 06:11:19 +0000
Message-ID: <21403.patch.0a18f5953217@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/0a18f5953217308f94ea777130bf2efa0f748d29
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only renames the "new_uuid" keyword argument to be just "uuid", as
changed in the previous nixpkgs commit on blivet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/filesystems/nixpart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/nixpart/default.nix b/pkgs/tools/filesystems/nixpart/default.nix
index c287c1cbf042..49a6af02ecfb 100644
--- a/pkgs/tools/filesystems/nixpart/default.nix
+++ b/pkgs/tools/filesystems/nixpart/default.nix
@@ -7,8 +7,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aszlig";
     repo = "nixpart";
-    rev = "478adc5823c3424b900dafcb5359d9925fe36e41";
-    sha256 = "0g07zjhzpqa7wjy9k0jpn87dzp5kp0xhdgj7r8hhf9b0mzl9jm1y";
+    rev = "63df5695b4de82e372ede5a0b6a3caff51f1ee81";
+    sha256 = "1snz3xgnjfyjl0393jv2l13vmjl7yjpch4fx8cabwq3v0504h7wh";
   };
 
   checkInputs = [ nix ];
