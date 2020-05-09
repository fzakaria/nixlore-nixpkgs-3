From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.dropbox: 9.5.0 -> 10.1.1
Date: Sat, 09 May 2020 01:58:30 +0000
Message-ID: <87315.patch.12a226426959@nixpkgs.nixlore.dev>
In-Reply-To: <87315@nixpkgs.nixlore.dev>
References: <87315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87315/commits/12a22642695963e85d610b46f05b57abd87dc25f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dropbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
index 3ca9d59e27f0..8ccb6b832a04 100644
--- a/pkgs/development/python-modules/dropbox/default.nix
+++ b/pkgs/development/python-modules/dropbox/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "dropbox";
-  version = "9.5.0";
+  version = "10.1.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0iz9hg1j7q9chka6fyzgpzqg2v4nbjx61xfvn9ixprxrdhvhr2hi";
+    sha256 = "009sw64s7mpk3byljjdf1vakh5yl6j03nxvj90nm8bb45xz6n7bn";
   };
 
   # Set DROPBOX_TOKEN environment variable to a valid token.
