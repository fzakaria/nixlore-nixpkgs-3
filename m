From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb: unstable-2020-03-03 -> 0.1
Date: Tue, 10 Mar 2020 18:31:02 +0000
Message-ID: <82269.patch.8f164717229b@nixpkgs.nixlore.dev>
In-Reply-To: <82269@nixpkgs.nixlore.dev>
References: <82269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82269/commits/8f164717229b8623d2af3f4a00f13390ed7a50d6
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openrgb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
index a9d8ded5a5c4..ff09d85a393e 100644
--- a/pkgs/applications/misc/openrgb/default.nix
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -12,15 +12,15 @@
 }:
 stdenv.mkDerivation rec {
   pname = "openrgb";
-  version = "unstable-${date}";
+  version = "0.1";
 
-  date = "2020-03-03";
+  date = "2020-03-28";
 
   src = fetchFromGitHub {
     owner = "CalcProgrammer1";
     repo = "OpenRGB";
-    rev = "d7298cafd02232a4da3843a5e6c810cb2ccd99f4";
-    sha256 = "0gjj8z3574dxx41d38khhq91c6g2z5jiws5k9hg0lryks97341ak";
+    rev = "release_${version}";
+    sha256 = "1jxyvf9ihb7kfvl1yp5d6w32hcbcxrjk11b1msyclkqwkd3r4b9m";
     fetchSubmodules = true;
   };
 
