From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomi: 0.9.10 -> 0.9.11
Date: Sun, 12 Jul 2015 16:27:19 +0000
Message-ID: <8777.patch.ee002725e669@nixpkgs.nixlore.dev>
In-Reply-To: <8777@nixpkgs.nixlore.dev>
References: <8777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8777/commits/ee002725e669ff863193916a942407b1ec1bba8a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/bomi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/bomi/default.nix b/pkgs/applications/video/bomi/default.nix
index 2f0c3070921a..0f77ce455def 100644
--- a/pkgs/applications/video/bomi/default.nix
+++ b/pkgs/applications/video/bomi/default.nix
@@ -36,13 +36,13 @@ in
 
 stdenv.mkDerivation rec {
   name = "bomi-${version}";
-  version = "0.9.10";
+  version = "0.9.11";
 
   src = fetchFromGitHub {
     owner = "xylosper";
     repo = "bomi";
     rev = "v${version}";
-    sha256 = "1c7497gks7yxzfy6jx77vn9zs2pdq7y6l9w61miwnkdm91093n17";
+    sha256 = "0bi8kspwf5xvi3qqbk9hxjddz0x6j1d8w5xw7c0agbyd6dbw8sn7";
   };
 
   buildInputs = with stdenv.lib;
