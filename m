From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urbit: 0.7.1 -> 0.7.2
Date: Thu, 14 Feb 2019 02:58:55 +0000
Message-ID: <55743.patch.0a86e881d955@nixpkgs.nixlore.dev>
In-Reply-To: <55743@nixpkgs.nixlore.dev>
References: <55743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55743/commits/0a86e881d955844c872d026cab7df972d0a31eb7
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 81c9e83d17e9..f18016ee0547 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "urbit-${version}";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
     rev = "v${version}";
-    sha256 = "1p0x5vdxibwygzxgfg94r1y1vib3hbsm6n6mdw2fsqlb3s5vrbx8";
+    sha256 = "0wwr0nr6r94p63g5xqprh86v3bvvfky8ki2qabxd6mj9ghh1b5gk";
     fetchSubmodules = true;
   };
 
