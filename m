From: "Yochai Meir" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8812au: compiles on linux 4.8
Date: Wed, 02 Nov 2016 06:29:28 +0000
Message-ID: <20073.patch.e70560ff98a6@nixpkgs.nixlore.dev>
In-Reply-To: <20073@nixpkgs.nixlore.dev>
References: <20073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20073/commits/e70560ff98a6ca4a29ed655fb0cfdde66bf7365d
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8812au/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
index 56f14b30acd1..6b1e93e59df0 100644
--- a/pkgs/os-specific/linux/rtl8812au/default.nix
+++ b/pkgs/os-specific/linux/rtl8812au/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Grawp";
     repo = "rtl8812au_rtl8821au";
-    rev = "9c5b2978ab079081dd1e981353be681a1cf495de";
-    sha256 = "0bx1vgs2qldwwhdgklbqz2vy9x4jg7cj3d6w6cpkndkcr7h0m5vz";
+    rev = "d716b38abf5ca7da72d2be0adfcebe98cceeda8f";
+    sha256 = "01z5p2vps3an69bbzca7ig14llc5rd6067pgs47kkhfjbsbws4ry";
   };
 
   hardeningDisable = [ "pic" ];
