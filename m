From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitAndTools.git-dit: Remove me as maintainer
Date: Sun, 24 Sep 2017 11:40:28 +0000
Message-ID: <29735.patch.351d630d8fbb@nixpkgs.nixlore.dev>
In-Reply-To: <29735@nixpkgs.nixlore.dev>
References: <29735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29735/commits/351d630d8fbbfa4d716fd8c537c7e4d9deeedc59
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the main developer (I'm co-author) of git dit refuses to add a
`Cargo.lock` file to the repository, which we need for packaging the
application for nixpkgs (I'm not even able anymore to build the 0.3.0
release on my own machine, without nixpkgs because of the missing
`Cargo.lock` file), I refuse to maintain the package any longer.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../version-management/git-and-tools/git-dit/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
index a4b552bcca37..aee1141f922b 100644
--- a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     description = "Decentralized Issue Tracking for git";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ profpatsch matthiasbeyer ];
+    maintainers = with maintainers; [ profpatsch ];
   };
 
 
