From: "Peter Jones" <pjones@pmade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump to latest git version to fix bug 482
Date: Tue, 17 Mar 2015 16:48:19 +0000
Message-ID: <6853.patch.755e174750dc@nixpkgs.nixlore.dev>
In-Reply-To: <6853@nixpkgs.nixlore.dev>
References: <6853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6853/commits/755e174750dc66175ec97407c8e09ba5a23f2398
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/conkeror/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/conkeror/default.nix b/pkgs/applications/networking/browsers/conkeror/default.nix
index 4cb356fcab1a..9c73d6b14c8e 100644
--- a/pkgs/applications/networking/browsers/conkeror/default.nix
+++ b/pkgs/applications/networking/browsers/conkeror/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchgit, unzip, firefox, makeWrapper }:
 
 stdenv.mkDerivation {
-  name = "conkeror-1.0pre-20140616";
+  name = "conkeror-1.0pre-20150227";
 
   src = fetchgit {
     url = git://repo.or.cz/conkeror.git;
-    rev = "98e89c7e5ff3a1069a0984338da01273cdb189a2";
-    sha256 = "284ba966efebfa0aaa768abc1a4f901e2ecf5db9d0391d904a49118b0b94fcd7";
+    rev = "6906955ef78caeb357b729e1f608dfe1f0171dcc";
+    sha256 = "1nhcp9gzp019qf9q34badnv4m8vbdynwpq8x77rs76xnp3rbg66k";
   };
 
   buildInputs = [ unzip makeWrapper ];
