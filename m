From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] scfbuild: bump to latest git (Jun 2017)
Date: Mon, 04 Mar 2019 00:59:03 +0000
Message-ID: <56794.patch.d1fdcf67b5ff@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794/commits/d1fdcf67b5ff6115144bc5e0b39376394514ee02
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release tags on the repo, unclear how versioning works,
keeping version number reported in repo for now.

Users of this (such as twemoji-color-font) have build instructions
that always grab latest git revision so this seems appropriate.
---
 pkgs/tools/misc/scfbuild/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/scfbuild/default.nix b/pkgs/tools/misc/scfbuild/default.nix
index a310135727db..1b7afdfbe9df 100644
--- a/pkgs/tools/misc/scfbuild/default.nix
+++ b/pkgs/tools/misc/scfbuild/default.nix
@@ -7,8 +7,8 @@ buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "eosrei";
     repo = "scfbuild";
-    rev = "c179c8d279b7cc0a9a3536a713ac880ac6010318";
-    sha256 = "1bsi7k4kkj914pycp1g92050hjxscyvc9qflqb3cv5yz3c93cs46";
+    rev = "9acc7fc5fedbf48683d8932dd5bd7583bf922bae";
+    sha256 = "1zlqsxkpg7zvmhdjgbqwwc9qgac2b8amzq8c5kwyh5cv95zcp6qn";
   };
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
