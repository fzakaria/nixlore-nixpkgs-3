From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdgmenumaker: 0.9 -> 1.1
Date: Tue, 01 Nov 2016 19:24:37 +0000
Message-ID: <20065.patch.6f4d4cd93be8@nixpkgs.nixlore.dev>
In-Reply-To: <20065@nixpkgs.nixlore.dev>
References: <20065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20065/commits/6f4d4cd93be882727169233d41a70b925b8ef158
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xdgmenumaker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index cf8bcb7a51b9..0d89510644ad 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "xdgmenumaker-${version}";
-  version = "0.9";
+  version = "1.1";
 
   src = fetchFromGitHub {
-    rev = version;
     owner = "gapan";
     repo = "xdgmenumaker";
-    sha256 = "1n29syadsgj0vpnkc8nji4k1c8gminr1xdriz5ck2bcygsgxkdrd";
+    rev = version;
+    sha256 = "11mqafpgfnz0h0d6fxd1xsfsjxzg1abvwqgwy9jmm5xhcjx3c3l7";
   };
 
   nativeBuildInputs = [
