From: "Fabian Thorand" <f.thorand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: 1.2.0-rc7 -> 1.2.1
Date: Sat, 22 Feb 2020 11:23:37 +0000
Message-ID: <80789.patch.1dff3413c533@nixpkgs.nixlore.dev>
In-Reply-To: <80789@nixpkgs.nixlore.dev>
References: <80789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80789/commits/1dff3413c5339ead892f2e8a959c218594f6d4b4
X-GitHub-Login: fatho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lmms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index 99503fc3942b..0420a52d89b8 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -5,13 +5,13 @@
 
 mkDerivation rec {
   pname = "lmms";
-  version = "1.2.0-rc7";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "LMMS";
     repo = "lmms";
     rev = "v${version}";
-    sha256 = "1hshzf2sbdfw37y9rz1ksgvn81kp2n23dp74lsaasc2n7wzjwdis";
+    sha256 = "08k2nfj0rw9mahr7pr90n79wviqmjmflrgcljc6y3x30v84wbp26";
     fetchSubmodules = true;
   };
 
