From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny: 0.5.1 -> 0.5.2-test
Date: Fri, 06 Mar 2020 01:10:47 +0000
Message-ID: <81855.patch.a8205b10e017@nixpkgs.nixlore.dev>
In-Reply-To: <81855@nixpkgs.nixlore.dev>
References: <81855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81855/commits/a8205b10e017f87f58ff327edbb801b83a0f973b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/tiny/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
index abb296d64744..6865d623c17c 100644
--- a/pkgs/applications/networking/irc/tiny/default.nix
+++ b/pkgs/applications/networking/irc/tiny/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tiny";
-  version = "0.5.1";
+  version = "0.5.2-test";
 
   src = fetchFromGitHub {
     owner = "osa1";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1m57xsrc7lzkrm8k1wh3yx3in5bhd0qjzygxdwr8lvigpsiy5caa";
+    sha256 = "09i0vkf9k4qga588wmz1z2mnnjz57bziff98vhwdvlw8dlidp7ip";
   };
 
-  cargoSha256 = "1s93zxk85wa7zw8745ba1sgipal75w1y18nc9vca6sig4pzvvj41";
+  cargoSha256 = "02iwc14df0vflp8l5gsaj7sqc08lmvsbs64bi1xaqrnvp0li8bvx";
 
   RUSTC_BOOTSTRAP = 1;
 
