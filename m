From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustRegistry: 2016-12-03 -> 2016-12-16
Date: Fri, 16 Dec 2016 23:20:50 +0000
Message-ID: <21218.patch.cda47275f4c4@nixpkgs.nixlore.dev>
In-Reply-To: <21218@nixpkgs.nixlore.dev>
References: <21218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21218/commits/cda47275f4c40064907ca08c9d7beabd496859b5
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index ef6dee3e3f7d..29fbac38bd0e 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,9 +7,9 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2016-12-03";
-  rev = "94e482dd6667aa239e5b3b8590fc9bfa0c1fd376";
-  sha256 = "0k300vhc0m8a0165pikl6rvyz0w20dnlacpb9b4jjl7gfixynlmz";
+  version = "2016-12-16";
+  rev = "1da5a7d0cd31d72324481760067bde5cf2e07be5";
+  sha256 = "0kbh3aq738sqns8w6yfia17fwrk98g6m763wqsqwhnrg2ndqrp8d";
 
   src = fetchFromGitHub {
       inherit rev;
