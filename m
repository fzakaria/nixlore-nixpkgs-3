From: "Haley Clark" <gmail.com@hdeanclark>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove comment.
Date: Thu, 16 Apr 2020 00:18:03 +0000
Message-ID: <85339.patch.96174462da92@nixpkgs.nixlore.dev>
In-Reply-To: <85339@nixpkgs.nixlore.dev>
References: <85339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85339/commits/96174462da92efff84e8077264fbc5102c8df0eb
X-GitHub-Login: hdclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ygor/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/ygor/default.nix b/pkgs/development/libraries/ygor/default.nix
index 63cfe368de36..7076e50adbb0 100644
--- a/pkgs/development/libraries/ygor/default.nix
+++ b/pkgs/development/libraries/ygor/default.nix
@@ -14,13 +14,9 @@ stdenv.mkDerivation rec {
   version = "20200415.1";
 
   src = fetchFromGitHub {
-    owner = "hdclark";
-    repo = "ygor";
-
-    # Reminder: the sha256 hash can be computed via:
-    #  nix-prefetch-url --unpack "https://github.com/hdclark/ygor/archive/${rev}.tar.gz"
-    #
-    rev = "eeedfb6a8ac4092f7391f1f7530b72ff5cf3c1e9";
+    owner  = "hdclark";
+    repo   = "ygor";
+    rev    = "eeedfb6a8ac4092f7391f1f7530b72ff5cf3c1e9";
     sha256 = "1x0mcamy74bk4fbv27ainxar0wwx6k57i0x7vy0m4dcx56j0rl8j";
   };
 
