From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitaly: fix build
Date: Mon, 02 Mar 2020 11:32:08 +0000
Message-ID: <81506.patch.7e56f5b7251b@nixpkgs.nixlore.dev>
In-Reply-To: <81506@nixpkgs.nixlore.dev>
References: <81506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81506/commits/7e56f5b7251b5b00063ab4230ca35c78e7b52908
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated dep git2go ecaeb7a21d47 -> v0.28.5 to fix build problem.
---
 pkgs/applications/version-management/gitlab/gitaly/deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/gitaly/deps.nix b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
index f710523103f6..c4704f125684 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/deps.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
@@ -842,8 +842,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/libgit2/git2go";
-      rev = "ecaeb7a21d47";
-      sha256 = "14r7ryff93r49g94f6kg66xc0y6rwb31lj22s3qmzmlgywk0pgvr";
+      rev = "v0.28.5";
+      sha256 = "1cbs3y53xklr5j580s76lpgv7rvjc2j6jwm7f7nw56wjq5vx5zyk";
     };
   }
   {
