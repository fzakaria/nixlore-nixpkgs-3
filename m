From: "Harmen" <harm@dds.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: add --quiet to --help
Date: Mon, 03 Jul 2017 09:43:37 +0000
Message-ID: <27082.patch.6dab2c72df48@nixpkgs.nixlore.dev>
In-Reply-To: <27082@nixpkgs.nixlore.dev>
References: <27082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27082/commits/6dab2c72df489bb9e65650066c2fb20691778d81
X-GitHub-Login: alicebob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 9e4f346f7a52..fa66a1f55406 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -47,6 +47,7 @@ Options:
       --leave-dotGit  Keep the .git directories.
       --fetch-submodules Fetch submodules.
       --builder       Clone as fetchgit does, but url, rev, and out option are mandatory.
+      --quiet         Only print the final json summary.
 "
     exit 1
 }
