From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vnote: 2.5 -> 2.6
Date: Sat, 01 Jun 2019 06:08:32 +0000
Message-ID: <62354.patch.f6c482cb4b03@nixpkgs.nixlore.dev>
In-Reply-To: <62354@nixpkgs.nixlore.dev>
References: <62354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62354/commits/f6c482cb4b0382a0fec6dde04cc00f7367dff04c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/vnote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
index 9cb24a512cc7..0e6921accb39 100644
--- a/pkgs/applications/office/vnote/default.nix
+++ b/pkgs/applications/office/vnote/default.nix
@@ -11,7 +11,7 @@ let
     categories = "Office";
   };
 in stdenv.mkDerivation rec {
-  version = "2.5";
+  version = "2.6";
   pname = "vnote";
 
   src = fetchFromGitHub {
@@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
     repo = "vnote";
     fetchSubmodules = true;
     rev = "v${version}";
-    sha256 = "17nl4z1k24wfl18f6fxs2chsmxc2526ckn5pddi2ckirbiwqwm60";
+    sha256 = "10lnzzwz7fjj55kbn3j6gdl9yi6a85mdjis586p3zcc4830mlv91";
   };
 
   nativeBuildInputs = [ qmake ];
