From: "David Pflug" <david@tpflug.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gargoyle: 2017-05-10 -> 2018-08-27
Date: Wed, 30 Aug 2017 00:56:58 +0000
Message-ID: <28724.patch.0ca15fa642b3@nixpkgs.nixlore.dev>
In-Reply-To: <28724@nixpkgs.nixlore.dev>
References: <28724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28724/commits/0ca15fa642b3628bb6c9110f46508d883ce7ca0f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gargoyle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
index 7a461fbfa0d7..4c5b2827a0e8 100644
--- a/pkgs/games/gargoyle/default.nix
+++ b/pkgs/games/gargoyle/default.nix
@@ -19,13 +19,13 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "gargoyle-2017-05-17";
+  name = "gargoyle-2017-08-27";
 
   src = fetchFromGitHub {
     owner = "garglk";
     repo = "garglk";
-    rev = "2da2824748b0b99107f481801f818efc54a43d3a";
-    sha256 = "184lgylcbhj205pfccwgl7avs0pczwrc53nvkzhj2p5inxak20kk";
+    rev = "65c95166f53adaa2e5e1a5e0d8a34e9219d06de6";
+    sha256 = "1agnap38qdf2n1v37ka3ky44j56yhvln4lzf13diyqhjmh9lvfq5";
   };
 
   nativeBuildInputs = [ jam pkgconfig ] ++ stdenv.lib.optional stdenv.isDarwin libtool;
