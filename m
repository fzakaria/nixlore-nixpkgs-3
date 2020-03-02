From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-c: git-2020-02-12 -> git-2020-05-01
Date: Mon, 02 Mar 2020 17:59:09 +0000
Message-ID: <81547.patch.1608d9f58ba5@nixpkgs.nixlore.dev>
In-Reply-To: <81547@nixpkgs.nixlore.dev>
References: <81547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81547/commits/1608d9f58ba548402226b59d99f335cd1a676289
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/orca-c/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
index a5318d9e54a6..3a4f4b2ce2b8 100644
--- a/pkgs/applications/audio/orca-c/default.nix
+++ b/pkgs/applications/audio/orca-c/default.nix
@@ -2,13 +2,13 @@
 stdenv.mkDerivation {
   pname = "orca-c";
 
-  version = "git-2020-02-12";
+  version = "git-2020-05-01";
 
   src = fetchFromGitHub {
     owner = "hundredrabbits";
     repo = "Orca-c";
-    rev = "c6d981d35bb7b93b9b43e1920d45a71f00328dd3";
-    sha256 = "00hmjcadv4w0y4ixbys8c6w43lcma48arjhikjr55grz9krlvwqa";
+    rev = "d7a3b169c5ed0b06a9ad0fdb3057704da9a0b6ce";
+    sha256 = "101y617a295hzwr98ykvza1sycxlk29kzxn2ybjwc718r0alkbzz";
   };
 
   buildInputs = [ ncurses portmidi ];
