From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix src.repo
Date: Thu, 29 Aug 2019 17:59:47 +0000
Message-ID: <67713.patch.9a897d4b1167@nixpkgs.nixlore.dev>
In-Reply-To: <67713@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713/commits/9a897d4b1167b44968efbbf1f5f5fdf1c39afbf5
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Vladyslav M. <dywedir@gra.red>
---
 pkgs/applications/networking/remote/waypipe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
index 4944211e2402..d253e766284f 100644
--- a/pkgs/applications/networking/remote/waypipe/default.nix
+++ b/pkgs/applications/networking/remote/waypipe/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
-    repo = pname;
+    repo = "waypipe";
     rev = "v${version}";
     sha256 = "13kp5snkksli0sj5ldkgybcs1s865f0qdak2w8796xvy8dg9jda8";
   };
