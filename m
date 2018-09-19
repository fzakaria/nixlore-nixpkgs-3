From: "Maciej Mazur" <mamciek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mr: 1.20170129 -> 1.20180726
Date: Wed, 19 Sep 2018 12:36:49 +0000
Message-ID: <46887.patch.5843e43d231a@nixpkgs.nixlore.dev>
In-Reply-To: <46887@nixpkgs.nixlore.dev>
References: <46887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46887/commits/5843e43d231abc6eb6509cfca4b3aa10f232ebc1
X-GitHub-Login: mamciek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/mr/default.nix b/pkgs/applications/version-management/mr/default.nix
index 16948003a7a1..94979056b933 100644
--- a/pkgs/applications/version-management/mr/default.nix
+++ b/pkgs/applications/version-management/mr/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchgit, perl }:
 
 stdenv.mkDerivation rec {
-  version = "1.20170129";
+  version = "1.20180726";
   name = "mr-${version}";
 
   src = fetchgit {
