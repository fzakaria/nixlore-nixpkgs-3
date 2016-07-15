From: "wrb" <wrb@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] youtube-dl: 2016.05.21.2 -> 2016.06.19.1 (#16338)
Date: Fri, 15 Jul 2016 12:19:03 +0000
Message-ID: <16985.patch.c561fe49a626@nixpkgs.nixlore.dev>
In-Reply-To: <16985@nixpkgs.nixlore.dev>
References: <16985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16985/commits/c561fe49a6266890acb80268dba4ad274c05af37
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22a7f3a849c8f2e2a3fbdeea5d6e0505171ae5fd)
---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index 28068b0af09c..0cda5c494f48 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -12,11 +12,11 @@
 buildPythonApplication rec {
 
   name = "youtube-dl-${version}";
-  version = "2016.05.21.2";
+  version = "2016.06.19.1";
 
   src = fetchurl {
     url = "http://yt-dl.org/downloads/${version}/${name}.tar.gz";
-    sha256 = "66f94fc97012c4c7a6338dc4df6ec62af66dcfc144c5e8c8cd8b5519756f1a98";
+    sha256 = "223c496be84dd57ba9f7d6a132a2732b67c79c7e26e64ecae1439472c10d0d45";
   };
 
   buildInputs = [ makeWrapper zip pandoc ];
