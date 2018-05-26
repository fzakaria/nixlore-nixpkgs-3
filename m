From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nvidia-texture-tools: 2.1.1 -> unstable-2019-08-10
Date: Sat, 26 May 2018 19:03:53 +0000
Message-ID: <41109.patch.fa755876dd3f@nixpkgs.nixlore.dev>
In-Reply-To: <41109@nixpkgs.nixlore.dev>
References: <41109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41109/commits/fa755876dd3fd663b0a8c58ff91c2e5c58c3f4f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nvidia-texture-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-texture-tools/default.nix b/pkgs/development/libraries/nvidia-texture-tools/default.nix
index d36014d45510..9ff7a860927d 100644
--- a/pkgs/development/libraries/nvidia-texture-tools/default.nix
+++ b/pkgs/development/libraries/nvidia-texture-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "nvidia-texture-tools-${version}";
-  version = "2.1.1";
+  version = "unstable-2019-08-10";
 
   src = fetchFromGitHub {
     owner = "castano";
     repo = "nvidia-texture-tools";
-    rev = version;
-    sha256 = "19b54w8y1x79q1hn2vdms5ckc4lzkzalqi2vifa3a3j7dn446vzn";
+    rev = "662d223626185f7c6c7e0d822a4796a691acc05a";
+    sha256 = "0s598qzcfnbw18vp4rha96hpar7j9mml7w6swzmvkk8pdlgrwsn5";
   };
 
   nativeBuildInputs = [ cmake ];
