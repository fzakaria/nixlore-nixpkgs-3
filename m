From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-repo: bump to version 1.23
Date: Thu, 16 Mar 2017 12:06:01 +0000
Message-ID: <23950.patch.4dc296ff93e7@nixpkgs.nixlore.dev>
In-Reply-To: <23950@nixpkgs.nixlore.dev>
References: <23950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23950/commits/4dc296ff93e743629b0763f44f6e57429dbe5eb4
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-repo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
index ad3311d967ae..0aa0a733258f 100644
--- a/pkgs/applications/version-management/git-repo/default.nix
+++ b/pkgs/applications/version-management/git-repo/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, python }:
 
 stdenv.mkDerivation {
-  name = "git-repo-1.22";
+  name = "git-repo-1.23";
   src = fetchurl {
     # I could not find a versioned url for the 1.21 version. In case
     # the sha mismatches, check the homepage for new version and sha.
     url = "http://commondatastorage.googleapis.com/git-repo-downloads/repo";
-    sha1 = "da0514e484f74648a890c0467d61ca415379f791";
+    sha1 = "xnv7mbiqfcz7sy5wlqi6i7v9dmpn97dc";
   };
 
   unpackPhase = "true";
