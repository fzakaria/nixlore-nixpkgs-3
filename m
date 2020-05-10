From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.volume-mixer: 3.36.6 -> 3.38.0
Date: Sun, 10 May 2020 10:44:55 +0000
Message-ID: <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
In-Reply-To: <87481@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481/commits/7a090b83998497ffeb9a8d7975b06784b1a4df6c
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
index 74283b1bf79e..1554d2de0456 100644
--- a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-volume-mixer";
-  version = "3.36.6";
+  version = "3.38.0";
 
   src = fetchFromGitHub {
     owner = "aleho";
     repo = "gnome-shell-volume-mixer";
     rev = version;
-    sha256 = "1s80w5csv82hxky33ql734z9df8zkg1r8xmxc9hl759z6rbqml9g";
+    sha256 = "12iqw1ggzqjgnb6pnp32z8d847wx2sbiz5dl316cgmc2pzn9anj5";
   };
 
   patches = [
