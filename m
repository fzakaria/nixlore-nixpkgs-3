From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-offline: 1.8.1 -> 1.8.2
Date: Tue, 11 Feb 2020 05:21:04 +0000
Message-ID: <79796.patch.9a46497150d3@nixpkgs.nixlore.dev>
In-Reply-To: <79796@nixpkgs.nixlore.dev>
References: <79796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79796/commits/9a46497150d3c31937d27ffa2359c336eb310abb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/apt-offline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
index 7e29c63347dd..825b8e1d90dd 100644
--- a/pkgs/tools/misc/apt-offline/default.nix
+++ b/pkgs/tools/misc/apt-offline/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "1.8.1";
+  version = "1.8.2";
   pname = "apt-offline";
 
   src = fetchFromGitHub {
     owner = "rickysarraf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0k79d1d8jiwg1s684r05njmk1dz8gsb8a9bl4agz7m31snc11j84";
+    sha256 = "1y9l4jwjk8qsh8x0kk0nqgk6mfsj7zp1gvapnm2bypywkwljbisz";
   };
 
   doCheck = false;
