From: "Gabriel Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove unused `deps.nix` file
Date: Sun, 28 May 2017 02:44:03 +0000
Message-ID: <26168.patch.c2c3d20030dd@nixpkgs.nixlore.dev>
In-Reply-To: <26168@nixpkgs.nixlore.dev>
References: <26168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26168/commits/c2c3d20030dd2e52986455e88aee46b83af090c3
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/kati/deps.nix | 11 -----------
 1 file changed, 11 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/kati/deps.nix

diff --git a/pkgs/development/tools/build-managers/kati/deps.nix b/pkgs/development/tools/build-managers/kati/deps.nix
deleted file mode 100644
index 596f763a2b25..000000000000
--- a/pkgs/development/tools/build-managers/kati/deps.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-[
-  {
-    goPackagePath = "github.com/golang/glog";
-    fetch = {
-      type = "git";
-      url = "https://github.com/golang/glog.git";
-      rev = "23def4e6c14b4da8ac2ed8007337bc5eb5007998";
-      sha256 = "0jb2834rw5sykfr937fxi8hxi2zy80sj2bdn9b3jb4b26ksqng30";
-    };
-  }
-]
