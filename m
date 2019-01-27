From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] git-town: init at 7.2.0 add some newlines
Date: Sun, 27 Jan 2019 21:37:10 +0000
Message-ID: <54732.patch.1407b31c6fc1@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/1407b31c6fc1f583b7a32483380668f27e347d13
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix  | 3 ++-
 pkgs/tools/misc/git-town/install.bash | 4 +++-
 pkgs/tools/misc/git-town/sha.nix      | 3 ++-
 pkgs/tools/misc/git-town/version.nix  | 3 ++-
 4 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index f3428f046b57..5e354229ebc5 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -14,4 +14,5 @@ in
     };
     go = go;
     version = version;
-  }
\ No newline at end of file
+  }
+
diff --git a/pkgs/tools/misc/git-town/install.bash b/pkgs/tools/misc/git-town/install.bash
index 883582f27cc9..4dd34d56062e 100755
--- a/pkgs/tools/misc/git-town/install.bash
+++ b/pkgs/tools/misc/git-town/install.bash
@@ -17,4 +17,6 @@ cd $GOPATH/src/github.com/Originate/git-town
 make build
 
 mkdir -p $out/bin
-install -m 0555 $GOPATH/bin/git-town $out/bin
\ No newline at end of file
+install -m 0555 $GOPATH/bin/git-town $out/bin
+
+
diff --git a/pkgs/tools/misc/git-town/sha.nix b/pkgs/tools/misc/git-town/sha.nix
index f747afd3074b..4593fcb1b2df 100644
--- a/pkgs/tools/misc/git-town/sha.nix
+++ b/pkgs/tools/misc/git-town/sha.nix
@@ -1 +1,2 @@
-"00zim9fp90bfpvagyq6di3s6v7f97azcrpxm8879ccj3jl8ysqh4"
\ No newline at end of file
+"00zim9fp90bfpvagyq6di3s6v7f97azcrpxm8879ccj3jl8ysqh4"
+
diff --git a/pkgs/tools/misc/git-town/version.nix b/pkgs/tools/misc/git-town/version.nix
index 95d0f246b65e..a3a3dae2e03d 100644
--- a/pkgs/tools/misc/git-town/version.nix
+++ b/pkgs/tools/misc/git-town/version.nix
@@ -1 +1,2 @@
-"7.2.0"
\ No newline at end of file
+"7.2.0"
+
