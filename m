From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] idea.clion: 1.2.5 -> 2016.2.1
Date: Sun, 04 Sep 2016 11:52:20 +0000
Message-ID: <18287.patch.46343d6dad01@nixpkgs.nixlore.dev>
In-Reply-To: <18287@nixpkgs.nixlore.dev>
References: <18287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18287/commits/46343d6dad0138ecfc831e0a03ab1af294dd268e
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index c6bb4a826e70..e28046eeba4b 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -120,12 +120,12 @@ in
 {
   clion = buildClion rec {
     name = "clion-${version}";
-    version = "1.2.5";
+    version = "2016.2.1";
     description  = "C/C++ IDE. New. Intelligent. Cross-platform";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = "https://download.jetbrains.com/cpp/${name}.tar.gz";
-      sha256 = "0ll1rcnnbd1if6x5rp3qw35lvp5zdzmvyg9n1lha89i34xiw36jp";
+      url = "https://download.jetbrains.com/cpp/CLion-${version}.tar.gz";
+      sha256 = "01a8qylfw8bsyywlxgysghjd7d2rlp9x3myd6nqhn7c1803pcks4";
     };
     wmClass = "jetbrains-clion";
   };
