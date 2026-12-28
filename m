From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add thomas-zahner
Date: Mon, 28 Dec 2026 11:42:48 +0000
Message-ID: <608431.patch.2f0448a0b6fa@nixpkgs.nixlore.dev>
In-Reply-To: <608431@nixpkgs.nixlore.dev>
References: <608431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608431/commits/2f0448a0b6fa07430d59a2a482d01a99180ce18c
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/ly/lychee/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9245ff4ed7f1..363751a4a22a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30428,6 +30428,12 @@
     githubId = 42005990;
     name = "Ali Mohammadzadeh";
   };
+  thomas-zahner = {
+    email = "thomas.zahner@protonmail.ch";
+    github = "thomas-zahner";
+    githubId = 26435820;
+    name = "Thomas Zahner";
+  };
   thomasdesr = {
     email = "git@hive.pw";
     github = "thomasdesr";
diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index d911d8f09382..1a1022018e2d 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -102,6 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       totoroot
       tuxinaut
+      thomas-zahner
     ];
     mainProgram = "lychee";
   };
