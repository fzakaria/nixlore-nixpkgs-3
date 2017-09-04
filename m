From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: 2017-08-28 -> 2017-09-02
Date: Mon, 04 Sep 2017 14:49:19 +0000
Message-ID: <28975.patch.0e8875285a16@nixpkgs.nixlore.dev>
In-Reply-To: <28975@nixpkgs.nixlore.dev>
References: <28975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28975/commits/0e8875285a16329cebcbf2acacc13d6eb19bdd47
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/alacritty/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index cc21703082ab..2316ce5ab298 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -29,13 +29,13 @@ let
 in
 
 buildRustPackage rec {
-  name = "alacritty-unstable-2017-08-28";
+  name = "alacritty-unstable-2017-09-02";
 
   src = fetchFromGitHub {
     owner = "jwilm";
     repo = "alacritty";
-    rev = "c4ece6dde3c9dcf825a44aa775535a65c0c376a6";
-    sha256 = "1n1ncz45h0zgprsm2wkj11i9wwpg3kba4wv5mcs1xx793aq16x82";
+    rev = "22fa4260fc9210fbb5288090df79c92e7b3788e4";
+    sha256 = "0jjvvm0fm25p1h1rgfqlnhq4bwrjdxpb2pgnmpik9pl7qwy3q7s1";
   };
 
   depsSha256 = "19lrj4i6vzmf22r6xg99zcwvzjpiar8pqin1m2nvv78xzxx5yvgb";
