From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-notifier: 1.5.0 -> 2.0.0
Date: Thu, 02 Nov 2017 17:25:41 +0000
Message-ID: <31141.patch.500300cf0ba6@nixpkgs.nixlore.dev>
In-Reply-To: <31141@nixpkgs.nixlore.dev>
References: <31141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31141/commits/500300cf0ba694b50949e9ad29b7b896893f2ee7
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminal-notifier/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/terminal-notifier/default.nix b/pkgs/applications/misc/terminal-notifier/default.nix
index 47cea34d4a54..c838eca50659 100644
--- a/pkgs/applications/misc/terminal-notifier/default.nix
+++ b/pkgs/applications/misc/terminal-notifier/default.nix
@@ -3,11 +3,12 @@
 stdenv.mkDerivation rec {
   name = "terminal-notifier-${version}";
 
-  version = "1.5.0";
+  version = "2.0.0";
 
   src = fetchzip {
     url = "https://github.com/alloy/terminal-notifier/releases/download/${version}/terminal-notifier-${version}.zip";
-    sha256 = "09x7vl0kddivqq3pyrk6sg1f0sv5l7nj0bmblq222zk3b09bgg8p";
+    sha256 = "0gi54v92hi1fkryxlz3k5s5d8h0s66cc57ds0vbm1m1qk3z4xhb0";
+    stripRoot = false;
   };
 
   dontBuild = true;
