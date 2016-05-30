From: "Kazunori Kajihiro" <likerichie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: fix incorrect hash
Date: Mon, 30 May 2016 12:16:11 +0000
Message-ID: <15830.patch.a0968ee9d1af@nixpkgs.nixlore.dev>
In-Reply-To: <15830@nixpkgs.nixlore.dev>
References: <15830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15830/commits/a0968ee9d1afbd70e4b7014517ee92aa48c48cba
X-GitHub-Login: k2nr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/hub/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index 551843d68e58..17e4b9b29f07 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = https://github.com/github/hub.git;
     rev = "refs/tags/v${version}";
-    sha256 = "0iwpy50jvb8w3nn6q857j9c3k7bp17azj8yc5brh04dpkyfysm02";
+    sha256 = "1vswkx4lm6x4s04453qkmv970gjn79ma39fmdg8mnzy7lh2swws6";
   };
 
 
