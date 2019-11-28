From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xvfb-run: use release tag as source version
Date: Thu, 28 Nov 2019 14:24:06 +0000
Message-ID: <74499.patch.1211d4a82303@nixpkgs.nixlore.dev>
In-Reply-To: <74499@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499/commits/1211d4a82303a5eb16d2a444c6b820c84818eb49
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xvfb-run/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
index 99db31ef1f93..a73a9ec52bd6 100644
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ b/pkgs/tools/misc/xvfb-run/default.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
     group = "xorg-team";
     owner = "xserver";
     repo = "xorg-server";
-    rev = "acb49777829b320d58a3a6c65828aabfffeb381e";
-    sha256 = "1ci6wzka62iwihccl4g48rm0fj119jg38z9nvxhwi0v7dvlvkwvh";
+    rev = "xorg-server-2_${version}";
+    sha256 = "03a2x0fds45j7dqsp31ifsr1bm8zl6yac925n0bqdf4sjiyscq20";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
