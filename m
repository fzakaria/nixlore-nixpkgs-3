From: "Stefan Lau" <github@stefanlau.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] selendroid: 0.11.0 -> 0.17.0
Date: Sun, 15 Oct 2017 11:56:02 +0000
Message-ID: <30430.patch.98aad83abcb1@nixpkgs.nixlore.dev>
In-Reply-To: <30430@nixpkgs.nixlore.dev>
References: <30430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30430/commits/98aad83abcb130815da647dbce7e2b98299ce9b7
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/selenium/selendroid/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/selenium/selendroid/default.nix b/pkgs/development/tools/selenium/selendroid/default.nix
index eac948db9bc0..dcc3893ee0de 100644
--- a/pkgs/development/tools/selenium/selendroid/default.nix
+++ b/pkgs/development/tools/selenium/selendroid/default.nix
@@ -4,15 +4,15 @@ with stdenv.lib;
 let
     name = "selendroid-standalone-${version}";
     pluginName = "selendroid-grid-plugin-${version}";
-    version = "0.11.0";
+    version = "0.17.0";
     srcs = {
       jar = fetchurl {
         url = "https://github.com/selendroid/selendroid/releases/download/${version}/${name}-with-dependencies.jar";
-        sha256 = "1p6k974pr2634q1g65wx243cxdqhac63x8w2gsmh6vnni0818clk";
+        sha256 = "10lxdsgp711pv8r6dk2aagnbvnn1b25zfqjvz7plc73zqhx1dxvw";
       };
       gridPlugin = fetchurl {
         url = "https://search.maven.org/remotecontent?filepath=io/selendroid/selendroid-grid-plugin/${version}/${pluginName}.jar";
-        sha256 = "1iazmdv2z0k03fa1xlfipwdf3s9j6404kkpfs5xdyy0513ah02a0";
+        sha256 = "1x6cjmp2hpghbgbf8vss0qaj2n4sfl29wp3bc4k1s3hnnpccvz70";
       };
     };
 in
