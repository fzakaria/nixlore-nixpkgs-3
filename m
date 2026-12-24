From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxc: 7.2.1 -> 7.2.2
Date: Thu, 24 Dec 2026 13:38:00 +0000
Message-ID: <606918.patch.48f77fd20f4e@nixpkgs.nixlore.dev>
In-Reply-To: <606918@nixpkgs.nixlore.dev>
References: <606918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606918/commits/48f77fd20f4ea139e4b2e96ea142af47f4ebe77a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index a345978ba811..0b6a003d44d7 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -7,13 +7,13 @@
   gfortran,
   perl,
   python3,
-  version ? "7.2.1",
+  version ? "7.2.2",
 }:
 
 let
   versionHashes = {
     "6.2.2" = "sha256-JYhuyW95I7Q0edLIe7H//+ej5vh6MdAGxXjmNxDMuhQ=";
-    "7.2.1" = "sha256-c15GGKKMUwaE3qGCjusu5TiddKW8PgCb0rwmQcmClyM=";
+    "7.2.2" = "sha256-xVl3P+HGhy+pxurwssyPKKy6ziFKf9/bAbAD7NCWrfQ=";
   };
 
 in
